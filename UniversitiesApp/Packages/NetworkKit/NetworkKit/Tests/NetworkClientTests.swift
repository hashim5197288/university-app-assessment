//
//  NetworkClientTests.swift
//  NetworkKit
//
//  Created by M.Hashim on 13/06/2026.
//


import Foundation
import Testing
@testable import NetworkKit


@Suite("NetworkClient Tests", .serialized)
struct NetworkClientTests {

    // Reset before each test
    private func reset() {
        URLProtocolMock.response = nil
        URLProtocolMock.responseData = nil
        URLProtocolMock.error = nil
    }

    // MARK: - SUCCESS

    @Test("Successful request returns decoded model")
    func test_success() async throws {

        reset()

        let json = """
        [
            { "name": "Test University" }
        ]
        """.data(using: .utf8)!

        URLProtocolMock.responseData = json
        URLProtocolMock.response = HTTPURLResponse(
            url: URL(string: "https://test.com")!,
            statusCode: 200,
            httpVersion: nil,
            headerFields: nil
        )

        let client = TestSessionFactory.makeClient()

        let result: [MockUniversity] = try await client.request(
            MockAPIService()
        )

        #expect(result.first?.name == "Test University")
    }

    // MARK: - HTTP ERROR

    @Test("Non-200 response throws server error")
    func test_http_error() async throws {

        reset()

        URLProtocolMock.responseData = Data()
        URLProtocolMock.response = HTTPURLResponse(
            url: URL(string: "https://test.com")!,
            statusCode: 500,
            httpVersion: nil,
            headerFields: nil
        )

        let client = TestSessionFactory.makeClient()

        do {
            let _: [MockUniversity] = try await client.request(
                MockAPIService()
            )
            Issue.record("Expected server error but succeeded")
        } catch {
            #expect(error is NetworkError)
        }
    }

    // MARK: - DECODING ERROR

    @Test("Invalid JSON triggers decoding failure")
    func test_decoding_failure() async throws {

        reset()

        let invalidJSON = """
        { "wrong": "format" }
        """.data(using: .utf8)!

        URLProtocolMock.responseData = invalidJSON
        URLProtocolMock.response = HTTPURLResponse(
            url: URL(string: "https://test.com")!,
            statusCode: 200,
            httpVersion: nil,
            headerFields: nil
        )

        let client = TestSessionFactory.makeClient()

        do {
            let _: [MockUniversity] = try await client.request(
                MockAPIService()
            )
            Issue.record("Expected decoding failure but succeeded")
        } catch {
            #expect(error is NetworkError)
        }
    }

    // MARK: - INVALID RESPONSE TYPE

    @Test("Invalid response type throws error")
    func test_invalid_response() async throws {

        reset()

        URLProtocolMock.responseData = Data()
        URLProtocolMock.response = URLResponse(
            url: URL(string: "https://test.com")!,
            mimeType: nil,
            expectedContentLength: 0,
            textEncodingName: nil
        )

        let client = TestSessionFactory.makeClient()

        do {
            let _: [MockUniversity] = try await client.request(
                MockAPIService()
            )
            Issue.record("Expected invalid response error")
        } catch {
            #expect(error is NetworkError)
        }
    }

    // MARK: - INVALID URL

    @Test("Invalid URL throws error")
    func test_invalid_url() async throws {

        reset()

        let client = NetworkClient(
            baseURL: "",
            session: URLSession.shared
        )

        do {
            let _: [MockUniversity] = try await client.request(
                MockAPIService(path: "///bad url")
            )
            Issue.record("Expected invalid URL error")
        } catch {
            #expect(error is URLError)
        }
    }
}

