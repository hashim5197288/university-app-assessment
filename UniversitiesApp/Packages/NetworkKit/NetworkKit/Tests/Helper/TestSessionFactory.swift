//
//  TestSessionFactory.swift
//  NetworkKit
//
//  Created by M.Hashim on 13/06/2026.
//


import Foundation
import NetworkKit

struct TestSessionFactory {

    static func makeSession() -> URLSession {
        let config = URLSessionConfiguration.ephemeral
        config.protocolClasses = [URLProtocolMock.self]
        return URLSession(configuration: config)
    }
    
    static func makeClient() -> NetworkClient {
        NetworkClient(
            baseURL: "https://test.com",
            session: makeSession()
        )
    }
}
