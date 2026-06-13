//
//  MockAPIService.swift
//  NetworkKit
//
//  Created by M.Hashim on 13/06/2026.
//


import Foundation
import NetworkKit

struct MockAPIService: APIService {

    let path: String
    nonisolated(unsafe) let method: HTTPMethod
    let headers: [String: String]?
    let queryItems: [URLQueryItem]?

    init(
        path: String = "/universities",
        method: HTTPMethod = .GET,
        headers: [String: String]? = nil,
        queryItems: [URLQueryItem]? = nil
    ) {
        self.path = path
        self.method = method
        self.headers = headers
        self.queryItems = queryItems
    }
}
