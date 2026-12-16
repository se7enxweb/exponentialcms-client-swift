// The iPhone, iPad and Mac Catalyst reader: a SwiftUI application around ReaderView.

import ExponentialReaderKit
import SwiftUI

@main
struct ExponentialReaderApp: App {
    @StateObject private var model = ReaderModel()

    var body: some Scene {
        WindowGroup {
            ReaderView(model: model)
        }
    }
}
