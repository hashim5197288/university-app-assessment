//
//  NetworkError.swift
//  NetworkKit
//
//  Created by M.Hashim on 11/06/2026.
//


import Foundation

public enum NetworkError: Error {

    case invalidURL
    case invalidResponse
    case decodingFailed
    case serverError(Int)
    case unknown
}