//
//  NetworkClient.swift
//  NetworkKit
//
//  Created by M.Hashim on 11/06/2026.
//

// RESPONSIBILITIES
// ─────────────────
// • Provides a concurrency-safe (actor) networking client for making HTTP requests.
// • Builds URLRequests from APIService (baseURL + path + method + headers + queryItems).
// • Performs requests with URLSession, validates HTTP responses, and decodes JSON into Decodable types.
// • Surfaces a clear error taxonomy (invalidURL, invalidResponse, serverError, decodingFailed).
// • Keeps networking concerns encapsulated and reusable across modules.

import Foundation

public final actor NetworkClient: NetworkClientProtocol {

    private let session: URLSession
    private let decoder: JSONDecoder
    private let baseURL: String

    public init(baseURL: String,
                session: URLSession = .shared,
                decoder: JSONDecoder = JSONDecoder()) {
        self.session = session
        self.decoder = decoder
        self.baseURL = baseURL
    }

    public func request<T: Decodable & Sendable>(
        _ service: APIService
    ) async throws -> T {
        
        let urlString = baseURL + service.path
        guard var components = URLComponents(string: urlString) else {
            throw NetworkError.invalidURL
        }

        components.queryItems = service.queryItems

        guard let url = components.url else {
            throw NetworkError.invalidURL
        }

        var request = URLRequest(url: url)
        request.httpMethod = service.method.rawValue
        request.allHTTPHeaderFields = service.headers

        do {
            let (data, response) = try await session.data(for: request)

            guard let httpResponse = response as? HTTPURLResponse else {
                throw NetworkError.invalidResponse
            }

            guard (200...299).contains(httpResponse.statusCode) else {
                throw NetworkError.serverError(httpResponse.statusCode)
            }

            do {
                return try decoder.decode(T.self, from: data)
            } catch {
                throw NetworkError.decodingFailed
            }

        } catch {
            throw error
        }
    }
}
