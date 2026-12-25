//
// EXPValues.swift
//
// The Objective-C value classes: content, location, a page of content, the contract version and the error domain.
// Written by hand over the generated Swift models; the Swift value stays reachable as `swiftValue`.
//

#if canImport(ObjectiveC)
import Foundation
import ExponentialClient

/// The error domain and user info keys of the errors the bridge reports. The error code is the HTTP status (0 when the
/// request never reached the server).
@objc(EXPClientError)
public final class EXPClientError: NSObject {
    /// The domain of every error the bridge reports.
    @objc public static let domain = "earth.exponential.client"
    /// The problem code of the server's answer (`not_found`, `unauthorized` ...), RFC 9457 `code`.
    @objc public static let problemCodeKey = "EXPProblemCode"
    /// The problem title of the server's answer.
    @objc public static let problemTitleKey = "EXPProblemTitle"
    /// The id of the request in the server's logs, when it sent one.
    @objc public static let requestIdKey = "EXPRequestId"

    /// The NSError for an error of the Swift client.
    public static func error(from error: any Error) -> NSError {
        guard let response = error as? ErrorResponse, case let .error(status, data, _, underlying) = response else {
            return error as NSError
        }
        var info: [String: Any] = [NSUnderlyingErrorKey: underlying as NSError]
        var message = (underlying as NSError).localizedDescription
        if let data, let problem = try? JSONDecoder().decode(Problem.self, from: data) {
            message = problem.detail ?? problem.title
            info[problemCodeKey] = problem.code.rawValue
            info[problemTitleKey] = problem.title
            if let requestId = problem.requestId {
                info[requestIdKey] = requestId
            }
        } else if status >= 400 {
            message = HTTPURLResponse.localizedString(forStatusCode: status)
        }
        info[NSLocalizedDescriptionKey] = message
        return NSError(domain: domain, code: status, userInfo: info)
    }
}

/// A location of the content tree (a node).
@objc(EXPLocation)
public final class EXPLocation: NSObject, @unchecked Sendable {
    public let swiftValue: Location

    public init(_ location: Location) {
        swiftValue = location
    }

    /// The location (node) id.
    @objc public var locationId: Int { swiftValue.id }
    /// The parent location id, nil for the top of the tree.
    @objc public var parentId: NSNumber? { swiftValue.parentId.map { NSNumber(value: $0) } }
    @objc public var contentId: Int { swiftValue.contentId }
    @objc public var depth: Int { swiftValue.depth }
    @objc public var pathString: String { swiftValue.pathString }
    @objc public var priority: Int { swiftValue.priority }
    @objc public var isHidden: Bool { swiftValue.hidden }
    @objc public var isInvisible: Bool { swiftValue.invisible }
    @objc public var urlAlias: String? { swiftValue.urlAlias }
    /// This location in the API.
    @objc public var href: String { swiftValue.href }
    /// The children of this location in the API.
    @objc public var childrenHref: String { swiftValue.childrenHref }

    override public var description: String { "<EXPLocation \(swiftValue.id) \(swiftValue.pathString)>" }
}

/// Content of any class.
@objc(EXPContent)
public final class EXPContent: NSObject, @unchecked Sendable {
    public let swiftValue: Content
    private let foundationFields: [String: Any]

    public init(_ content: Content) {
        swiftValue = content
        foundationFields = EXPContent.fieldMap(of: content).mapValues(EXPContent.foundationObject)
    }

    /// The fields by identifier (the contract types them as one free-form object).
    static func fieldMap(of content: Content) -> [String: JSONValue] {
        if case let .dictionary(fields) = content.fields { return fields }
        return [:]
    }

    /// The content object id.
    @objc public var contentId: Int { swiftValue.id }
    @objc public var remoteId: String { swiftValue.remoteId }
    @objc public var classIdentifier: String { swiftValue.classIdentifier }
    /// The name of the content class (`className` in the Swift value; NSObject already has a `className`).
    @objc public var contentClassName: String { swiftValue.className }
    /// The name, in the translation read.
    @objc public var name: String { swiftValue.name }
    /// The translation the fields are read in (eng-GB).
    @objc public var language: String { swiftValue.language }
    @objc public var languages: [String] { swiftValue.languages }
    @objc public var mainLanguage: String { swiftValue.mainLanguage }
    /// nil when the content was never published.
    @objc public var published: Date? { swiftValue.published }
    @objc public var modified: Date? { swiftValue.modified }
    /// 0 when the contract gives none (null).
    @objc public var ownerId: Int { swiftValue.ownerId ?? 0 }
    /// 0 when the contract gives none (null).
    @objc public var sectionId: Int { swiftValue.sectionId ?? 0 }
    /// 0 when the content has no main location (null).
    @objc public var mainLocationId: Int { swiftValue.mainLocationId ?? 0 }
    /// The address on the site, in this siteaccess; nil when it has none.
    @objc public var url: String? { swiftValue.url }
    /// The location this content was read at; nil when it was read without one.
    @objc public var location: EXPLocation? { swiftValue.location.map(EXPLocation.init) }
    /// This content in the API.
    @objc public var href: String { swiftValue.href }
    /// The fields by identifier, as Foundation objects (NSString, NSNumber, NSArray, NSDictionary, NSNull).
    @objc public var fields: [String: Any] { foundationFields }

    /// One field by identifier, nil when the class has no such field.
    @objc(fieldWithIdentifier:)
    public func field(_ identifier: String) -> Any? {
        foundationFields[identifier]
    }

    /// The plain text of the rich text fields (intro, short description, description, body first, then the rest by
    /// identifier), separated by blank lines; empty when there is none.
    @objc public var plainText: String {
        let preferred = ["intro", "short_description", "description", "full_intro", "body", "text"]
        var texts: [(rank: Int, identifier: String, text: String)] = []
        for (identifier, value) in EXPContent.fieldMap(of: swiftValue) {
            guard case let .dictionary(field) = value, case let .string(text)? = field["text"] else { continue }
            let trimmed = text.trimmingCharacters(in: .whitespacesAndNewlines)
            guard !trimmed.isEmpty else { continue }
            texts.append((preferred.firstIndex(of: identifier) ?? preferred.count, identifier, trimmed))
        }
        texts.sort { ($0.rank, $0.identifier) < ($1.rank, $1.identifier) }
        return texts.map(\.text).joined(separator: "\n\n")
    }

    override public var description: String { "<EXPContent \(swiftValue.id) \(swiftValue.classIdentifier) \"\(swiftValue.name)\">" }

    static func foundationObject(_ value: JSONValue) -> Any {
        switch value {
        case let .string(string): return string
        case let .int(int): return NSNumber(value: int)
        case let .double(double): return NSNumber(value: double)
        case let .bool(bool): return NSNumber(value: bool)
        case let .array(array): return array.map(foundationObject)
        case let .dictionary(dictionary): return dictionary.mapValues(foundationObject)
        case .null: return NSNull()
        }
    }
}

/// A page of content: the children of a location or search hits.
@objc(EXPContentPage)
public final class EXPContentPage: NSObject, @unchecked Sendable {
    public let swiftValue: ContentPage

    public init(_ page: ContentPage) {
        swiftValue = page
    }

    @objc public var items: [EXPContent] { swiftValue.items.map(EXPContent.init) }
    /// All matches, of which this page holds `items`.
    @objc public var total: Int { swiftValue.total }
    @objc public var limit: Int { swiftValue.limit }
    @objc public var offset: Int { swiftValue.offset }
    /// Pass as cursor for the next page; nil on the last.
    @objc public var nextCursor: String? { swiftValue.nextCursor }

    override public var description: String { "<EXPContentPage \(swiftValue.offset)+\(swiftValue.items.count) of \(swiftValue.total)>" }
}

/// The contract of the installation: versions and hashes, to detect drift.
@objc(EXPVersion)
public final class EXPVersion: NSObject, @unchecked Sendable {
    public let swiftValue: Version

    public init(_ version: Version) {
        swiftValue = version
    }

    @objc public var api: Int { swiftValue.api }
    /// The hash of the OpenAPI document (X-Exponential-Schema).
    @objc public var schemaHash: String { swiftValue.schemaHash }
    @objc public var kernel: String { swiftValue.kernel }
    @objc public var siteaccess: String { swiftValue.siteaccess }
    @objc public var classes: Int { swiftValue.classes }
}
#endif
