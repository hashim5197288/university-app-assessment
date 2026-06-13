//
//  NetworkClientProtocol.swift
//  NetworkKit
//
//  Created by M.Hashim on 11/06/2026.
//


import Foundation

public protocol NetworkClientProtocol {

    func request<T: Decodable>(
        _ service: APIService
    ) async throws -> T
}