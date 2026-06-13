//
//  APIService.swift
//  NetworkKit
//
//  Created by M.Hashim on 11/06/2026.
//


import Foundation

/// Describes a network endpoint by specifying path, HTTP method, headers, and query parameters for request construction.
public protocol APIService: Sendable {
    var path: String { get }
    var method: HTTPMethod { get }
    var headers: [String: String]? { get }
    var queryItems: [URLQueryItem]? { get }
}
