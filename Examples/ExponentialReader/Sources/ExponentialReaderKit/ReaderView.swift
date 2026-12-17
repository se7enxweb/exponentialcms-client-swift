import ExponentialClient
import SwiftUI

/// The reader: the outline of a site's content tree beside the selected item. The same view serves the AppKit
/// application on macOS and the SwiftUI application on iPhone, iPad and Mac Catalyst.
@MainActor
public struct ReaderView: View {
    @ObservedObject private var model: ReaderModel
    @State private var editingSite = false

    public init(model: ReaderModel) {
        self.model = model
    }

    public var body: some View {
        NavigationSplitView {
            List(selection: $model.selection) {
                ForEach(model.roots) { node in
                    NodeRow(node: node, model: model)
                }
            }
            .navigationTitle("Content")
            .overlay {
                if model.isLoading {
                    ProgressView()
                }
            }
            .safeAreaInset(edge: .bottom) {
                SiteBar(model: model, editingSite: $editingSite)
            }
        } detail: {
            ItemView(model: model)
        }
        .sheet(isPresented: $editingSite) {
            SiteSheet(model: model, isPresented: $editingSite)
        }
        .task {
            if model.roots.isEmpty {
                await model.reload()
            }
        }
        .onChange(of: model.selection) { _ in
            Task { await model.showSelection() }
        }
    }
}

/// A location in the outline; its children are read when it is first expanded.
@MainActor
struct NodeRow: View {
    @ObservedObject var node: TreeNode
    let model: ReaderModel

    var body: some View {
        if let children = node.children, children.isEmpty {
            label
        } else {
            DisclosureGroup(isExpanded: expanded) {
                if let children = node.children {
                    ForEach(children) { child in
                        NodeRow(node: child, model: model)
                    }
                } else {
                    ProgressView()
                        .controlSize(.small)
                }
            } label: {
                label
            }
        }
    }

    private var label: some View {
        Label(node.title, systemImage: node.children?.isEmpty == true ? "doc.text" : "folder")
            .tag(node.id)
    }

    private var expanded: Binding<Bool> {
        Binding {
            node.isExpanded
        } set: { isExpanded in
            node.isExpanded = isExpanded
            if isExpanded {
                Task { await model.expand(node) }
            }
        }
    }
}

/// The site the reader shows, with buttons to change it and read it again.
@MainActor
struct SiteBar: View {
    @ObservedObject var model: ReaderModel
    @Binding var editingSite: Bool

    var body: some View {
        HStack {
            Image(systemName: "globe")
            Text(URL(string: model.siteURL)?.host ?? model.siteURL)
                .lineLimit(1)
                .truncationMode(.middle)
            Spacer()
            Button {
                editingSite = true
            } label: {
                Image(systemName: "pencil")
            }
            .help("Change the site")
            Button {
                Task { await model.reload() }
            } label: {
                Image(systemName: "arrow.clockwise")
            }
            .help("Read the site again")
        }
        .buttonStyle(.borderless)
        .font(.callout)
        .foregroundStyle(.secondary)
        .padding(10)
        .background(.bar)
    }
}

/// Asks for the address of another site.
@MainActor
struct SiteSheet: View {
    @ObservedObject var model: ReaderModel
    @Binding var isPresented: Bool
    @State private var draft = ""

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Site address")
                .font(.headline)
            Text("The address of an Exponential site; the reader uses its content API at /api/content/v1.")
                .font(.callout)
                .foregroundStyle(.secondary)
            TextField(ReaderModel.defaultSiteURL, text: $draft)
                .textFieldStyle(.roundedBorder)
                .autocorrectionDisabled()
                #if os(iOS)
                .keyboardType(.URL)
                .textInputAutocapitalization(.never)
                #endif
                .onSubmit { open() }
            HStack {
                Button("Demo site") {
                    draft = ReaderModel.defaultSiteURL
                }
                Spacer()
                Button("Cancel", role: .cancel) {
                    isPresented = false
                }
                .keyboardShortcut(.cancelAction)
                Button("Open") { open() }
                    .keyboardShortcut(.defaultAction)
            }
        }
        .padding()
        .frame(minWidth: 380)
        .onAppear {
            draft = model.siteURL
        }
    }

    private func open() {
        isPresented = false
        let site = draft
        Task { await model.open(siteURL: site) }
    }
}

/// The selected item: its name, class, date, address and text.
@MainActor
struct ItemView: View {
    @ObservedObject var model: ReaderModel

    var body: some View {
        if let item = model.item {
            ScrollView {
                VStack(alignment: .leading, spacing: 12) {
                    Text(item.name)
                        .font(.largeTitle.bold())
                    Text([item.className, item.modified?.formatted(date: .abbreviated, time: .shortened)]
                        .compactMap { $0 }.joined(separator: " · "))
                        .foregroundStyle(.secondary)
                    if let address = item.url, let url = URL(string: address) {
                        Link(address, destination: url)
                            .font(.callout)
                    }
                    Divider()
                    Text(text(of: item))
                }
                .textSelection(.enabled)
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
            }
            .navigationTitle(item.name)
        } else if let message = model.errorMessage {
            VStack(spacing: 8) {
                Image(systemName: "exclamationmark.triangle")
                    .font(.largeTitle)
                Text(message)
                    .multilineTextAlignment(.center)
            }
            .foregroundStyle(.secondary)
            .padding()
        } else {
            Text("Select an item in the outline.")
                .foregroundStyle(.secondary)
        }
    }

    private func text(of item: Content) -> String {
        let text = ContentText.plainText(of: item)
        return text.isEmpty ? "This item has no text." : text
    }
}
