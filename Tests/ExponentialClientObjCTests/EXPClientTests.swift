// The Objective-C bridge against tests/mock_server.py (EXP_MOCK_URL, default http://127.0.0.1:8765); skipped when no
// server answers there. The value classes are checked against a decoded answer without a server.

#if canImport(ObjectiveC)
import ExponentialClient
@testable import ExponentialClientObjC
import Foundation
import XCTest

final class EXPClientTests: XCTestCase {
    private var mockURL: String {
        ProcessInfo.processInfo.environment["EXP_MOCK_URL"] ?? "http://127.0.0.1:8765"
    }

    private func client() throws -> EXPClient {
        guard ProcessInfo.processInfo.environment["EXP_MOCK_URL"] != nil else {
            throw XCTSkip("EXP_MOCK_URL is not set: start tests/mock_server.py and set it")
        }
        let client = EXPClient(baseURL: mockURL + "/")
        client.completionQueue = DispatchQueue(label: "tests")
        return client
    }

    func testBaseURL() {
        XCTAssertEqual(EXPClient(baseURL: "https://www.example.com/").apiBaseURL, "https://www.example.com/api/content/v1")
        XCTAssertEqual(EXPClient(baseURL: "https://www.example.com/api/content/v1").apiBaseURL, "https://www.example.com/api/content/v1")
    }

    func testVersion() throws {
        let client = try client()
        let done = expectation(description: "version")
        client.fetchVersion { version, error in
            XCTAssertNil(error)
            XCTAssertEqual(version?.schemaHash, "89e87004e090")
            XCTAssertEqual(version?.siteaccess, "site")
            done.fulfill()
        }
        wait(for: [done], timeout: 10)
    }

    func testProblemBecomesNSError() throws {
        let client = try client()
        let done = expectation(description: "content")
        client.fetchContent(id: 1) { content, error in
            XCTAssertNil(content)
            XCTAssertEqual(error?.domain, EXPClientError.domain)
            XCTAssertEqual(error?.code, 404)
            XCTAssertEqual(error?.userInfo[EXPClientError.problemCodeKey] as? String, "not_found")
            XCTAssertEqual(error?.localizedDescription, "Not found")
            done.fulfill()
        }
        wait(for: [done], timeout: 10)
    }

    func testContentValues() throws {
        let json = """
        {"id":95,"remoteId":"r95","classIdentifier":"article","className":"Article","name":"Hello","language":"eng-GB",
         "languages":["eng-GB"],"mainLanguage":"eng-GB","published":"2026-01-02T03:04:05+00:00",
         "modified":"2026-01-02T03:04:05+00:00","ownerId":14,"sectionId":1,"mainLocationId":97,
         "url":"https://www.example.com/hello",
         "location":{"id":97,"remoteId":null,"parentId":2,"contentId":95,"depth":2,"pathString":"/1/2/97/","priority":0,
                     "hidden":false,"invisible":false,"urlAlias":"hello",
                     "href":"https://www.example.com/api/content/v1/locations/97",
                     "childrenHref":"https://www.example.com/api/content/v1/locations/97/children"},
         "href":"https://www.example.com/api/content/v1/content/95",
         "fields":{"title":"Hello","rating":4,"body":{"html":"<p>Body</p>","text":"Body","xml":null,"links":[]},
                   "intro":{"html":"<p>Intro</p>","text":" Intro ","xml":null,"links":[]}}}
        """
        let content = EXPContent(try CodableHelper().decode(Content.self, from: Data(json.utf8)).get())
        XCTAssertEqual(content.contentId, 95)
        XCTAssertEqual(content.contentClassName, "Article")
        XCTAssertEqual(content.location?.locationId, 97)
        XCTAssertEqual(content.location?.parentId, 2)
        XCTAssertEqual(content.field("title") as? String, "Hello")
        XCTAssertEqual(content.field("rating") as? NSNumber, 4)
        XCTAssertNil(content.field("missing"))
        XCTAssertEqual(content.plainText, "Intro\n\nBody")
    }
}
#endif
