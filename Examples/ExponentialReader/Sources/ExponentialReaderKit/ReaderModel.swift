import ExponentialClient
import Foundation

/// One location of the content tree in the outline. Its children are read when it is first expanded.
@MainActor
public final class TreeNode: ObservableObject, Identifiable {
    /// The location (node) id.
    public let id: Int
    public let title: String
    public let classIdentifier: String
    /// nil until read; empty for a location without children.
    @Published public internal(set) var children: [TreeNode]?
    @Published public var isExpanded = false

    init(_ content: Content) {
        id = content.location?.id ?? content.mainLocationId ?? content.id
        title = content.name
        classIdentifier = content.classIdentifier
    }
}

/// The state of the reader: the site, the outline of its content tree and the item on display.
@MainActor
public final class ReaderModel: ObservableObject {
    /// The site the reader opens first, as the Flutter example does.
    public static let defaultSiteURL = "https://demo.exponential.earth"
    /// The top of the content tree of a site.
    public static let rootLocationId = 2
    private static let siteURLKey = "ExponentialReader.siteURL"

    /// The address of the site (`https://www.example.com`); the API is below it at `/api/content/v1`.
    @Published public private(set) var siteURL: String
    @Published public private(set) var roots: [TreeNode] = []
    @Published public private(set) var isLoading = false
    @Published public private(set) var errorMessage: String?
    /// The location id selected in the outline.
    @Published public var selection: Int?
    /// The content at the selected location.
    @Published public private(set) var item: Content?

    private var configuration: ExponentialClientAPIConfiguration

    public init(siteURL: String? = nil) {
        let site = siteURL ?? UserDefaults.standard.string(forKey: Self.siteURLKey) ?? Self.defaultSiteURL
        self.siteURL = site
        configuration = Self.configuration(for: site)
    }

    /// Reads another site and remembers it.
    public func open(siteURL: String) async {
        let site = siteURL.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !site.isEmpty else { return }
        self.siteURL = site
        UserDefaults.standard.set(site, forKey: Self.siteURLKey)
        configuration = Self.configuration(for: site)
        await reload()
    }

    /// Reads the top of the content tree again.
    public func reload() async {
        roots = []
        selection = nil
        item = nil
        errorMessage = nil
        isLoading = true
        defer { isLoading = false }
        do {
            roots = try await children(of: Self.rootLocationId)
        } catch {
            errorMessage = Self.message(for: error)
        }
    }

    /// Reads the children of a node unless they are known.
    public func expand(_ node: TreeNode) async {
        guard node.children == nil else { return }
        do {
            node.children = try await children(of: node.id)
        } catch {
            node.children = []
            errorMessage = Self.message(for: error)
        }
    }

    /// Reads the content at the selected location.
    public func showSelection() async {
        guard let locationId = selection else {
            item = nil
            return
        }
        do {
            let content = try await ContentAPI.getLocation(locationId: locationId, apiConfiguration: configuration)
            if selection == locationId {
                item = content
                errorMessage = nil
            }
        } catch {
            errorMessage = Self.message(for: error)
        }
    }

    private func children(of locationId: Int) async throws -> [TreeNode] {
        var nodes: [TreeNode] = []
        var cursor: String?
        repeat {
            let page = try await ContentAPI.listChildren(locationId: locationId, limit: 50, cursor: cursor,
                                                         apiConfiguration: configuration)
            nodes += page.items.map { TreeNode($0) }
            cursor = page.nextCursor
        } while cursor != nil && nodes.count < 500
        return nodes
    }

    private static func configuration(for site: String) -> ExponentialClientAPIConfiguration {
        var base = site
        while base.hasSuffix("/") {
            base.removeLast()
        }
        return ExponentialClientAPIConfiguration(basePath: base + "/api/content/v1")
    }

    private static func message(for error: any Error) -> String {
        guard let response = error as? ErrorResponse, case let .error(status, data, _, underlying) = response else {
            return error.localizedDescription
        }
        if let data, let problem = try? JSONDecoder().decode(Problem.self, from: data) {
            return "\(problem.title) (\(status))" + (problem.detail.map { ": \($0)" } ?? "")
        }
        return status >= 400 ? "HTTP \(status)" : underlying.localizedDescription
    }
}

/// The readable text of a content item.
public enum ContentText {
    /// The plain text of the rich text fields (intro, short description, description, body first, then the rest by
    /// identifier), separated by blank lines.
    public static func plainText(of content: Content) -> String {
        let preferred = ["intro", "short_description", "description", "full_intro", "body", "text"]
        var texts: [(rank: Int, identifier: String, text: String)] = []
        guard case let .dictionary(fields) = content.fields else { return "" }
        for (identifier, value) in fields {
            guard case let .dictionary(field) = value, case let .string(text)? = field["text"] else { continue }
            let trimmed = text.trimmingCharacters(in: .whitespacesAndNewlines)
            guard !trimmed.isEmpty else { continue }
            texts.append((preferred.firstIndex(of: identifier) ?? preferred.count, identifier, trimmed))
        }
        texts.sort { ($0.rank, $0.identifier) < ($1.rank, $1.identifier) }
        return texts.map(\.text).joined(separator: "\n\n")
    }
}
