//
// EXPClient.swift
//
// The Objective-C client: the operations of the Swift client with completion handlers. Written by hand.
//

#if canImport(ObjectiveC)
import Foundation
import ExponentialClient

/// A client of one installation's content REST API, for Objective-C.
///
/// Every operation calls its completion handler once, on `completionQueue` (the main queue unless set), with either a
/// value or an NSError of the domain `EXPClientError.domain`.
@available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
@objc(EXPClient)
public final class EXPClient: NSObject, @unchecked Sendable {
    /// The configuration of the Swift client this client uses (its own, not the shared one).
    public let configuration: ExponentialClientAPIConfiguration

    /// The API's base address: the site address followed by `/api/content/v1`.
    @objc public var apiBaseURL: String { configuration.basePath }

    /// The translation to read (`eng-GB`); nil for the siteaccess languages in order.
    @objc public var language: String?

    /// The queue the completion handlers are called on.
    @objc public var completionQueue: DispatchQueue = .main

    /// A bearer token sent with every request; nil for anonymous access.
    @objc public var bearerToken: String? {
        didSet {
            configuration.customHeaders["Authorization"] = bearerToken.map { "Bearer \($0)" }
        }
    }

    /// A client of the site at `baseURL` (`https://www.example.com`). An address that already ends in
    /// `/api/content/v1` is taken as it is.
    @objc(initWithBaseURL:)
    public init(baseURL: String) {
        var base = baseURL
        while base.hasSuffix("/") {
            base.removeLast()
        }
        if !base.hasSuffix("/api/content/v1") {
            base += "/api/content/v1"
        }
        configuration = ExponentialClientAPIConfiguration(basePath: base)
        super.init()
    }

    /// The contract of the installation (versions and schema hash).
    @objc(fetchVersionWithCompletion:)
    public func fetchVersion(completion: @escaping @Sendable (EXPVersion?, NSError?) -> Void) {
        let configuration = configuration
        run(completion) {
            EXPVersion(try await ContractAPI.getVersion(apiConfiguration: configuration))
        }
    }

    /// Content by its id.
    @objc(fetchContentWithId:completion:)
    public func fetchContent(id: Int, completion: @escaping @Sendable (EXPContent?, NSError?) -> Void) {
        let (configuration, language) = (configuration, language)
        run(completion) {
            EXPContent(try await ContentAPI.getContent(contentId: id, lang: language, apiConfiguration: configuration))
        }
    }

    /// Content by its remote id.
    @objc(fetchContentWithRemoteId:completion:)
    public func fetchContent(remoteId: String, completion: @escaping @Sendable (EXPContent?, NSError?) -> Void) {
        let (configuration, language) = (configuration, language)
        run(completion) {
            EXPContent(try await ContentAPI.getContentByRemoteId(remoteId: remoteId, lang: language, apiConfiguration: configuration))
        }
    }

    /// The content at a location (node).
    @objc(fetchLocationWithId:completion:)
    public func fetchLocation(id: Int, completion: @escaping @Sendable (EXPContent?, NSError?) -> Void) {
        let (configuration, language) = (configuration, language)
        run(completion) {
            EXPContent(try await ContentAPI.getLocation(locationId: id, lang: language, apiConfiguration: configuration))
        }
    }

    /// The content at a site address (`/about/team`).
    @objc(fetchContentAtPath:completion:)
    public func fetchContent(path: String, completion: @escaping @Sendable (EXPContent?, NSError?) -> Void) {
        let (configuration, language) = (configuration, language)
        run(completion) {
            EXPContent(try await ContentAPI.resolvePath(path: path, lang: language, apiConfiguration: configuration))
        }
    }

    /// The children of a location, sorted as the location sorts them. A `limit` of 0 takes the server's default.
    @objc(fetchChildrenOfLocation:limit:offset:completion:)
    public func fetchChildren(locationId: Int, limit: Int, offset: Int,
                              completion: @escaping @Sendable (EXPContentPage?, NSError?) -> Void) {
        let (configuration, language) = (configuration, language)
        run(completion) {
            EXPContentPage(try await ContentAPI.listChildren(locationId: locationId, lang: language,
                                                             limit: limit > 0 ? limit : nil, offset: offset,
                                                             apiConfiguration: configuration))
        }
    }

    /// Full text search. `parentLocationId` 0 searches the whole tree; a `limit` of 0 takes the server's default.
    @objc(searchWithQuery:parentLocationId:limit:offset:completion:)
    public func search(query: String, parentLocationId: Int, limit: Int, offset: Int,
                       completion: @escaping @Sendable (EXPContentPage?, NSError?) -> Void) {
        let (configuration, language) = (configuration, language)
        run(completion) {
            EXPContentPage(try await ContentAPI.search(q: query, parentLocationId: parentLocationId > 0 ? parentLocationId : nil,
                                                       lang: language, limit: limit > 0 ? limit : nil, offset: offset,
                                                       apiConfiguration: configuration))
        }
    }

    private func run<Value: Sendable>(_ completion: @escaping @Sendable (Value?, NSError?) -> Void,
                                      _ operation: @escaping @Sendable () async throws -> Value) {
        let queue = completionQueue
        Task {
            do {
                let value = try await operation()
                queue.async { completion(value, nil) }
            } catch {
                let nsError = EXPClientError.error(from: error)
                queue.async { completion(nil, nsError) }
            }
        }
    }
}
#endif
