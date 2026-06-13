//
//  URLProtocolMock.swift
//  NetworkKit
//
//  Created by M.Hashim on 13/06/2026.
//


import Foundation

final class URLProtocolMock: URLProtocol  {

    nonisolated(unsafe) static var responseData: Data?
    nonisolated(unsafe) static var response: URLResponse?
    nonisolated(unsafe) static var error: Error?

    override class func canInit(with request: URLRequest) -> Bool {
        
        return true
    }

    override class func canonicalRequest(for request: URLRequest) -> URLRequest {
        request
    }

    override func startLoading() {

        if let error = URLProtocolMock.error {
            client?.urlProtocol(self, didFailWithError: error)
            return
        }

        if let response = URLProtocolMock.response {
            client?.urlProtocol(self, didReceive: response, cacheStoragePolicy: .notAllowed)
        }

        if let data = URLProtocolMock.responseData {
            client?.urlProtocol(self, didLoad: data)
        }

        client?.urlProtocolDidFinishLoading(self)
    }

    override func stopLoading() {}
}
