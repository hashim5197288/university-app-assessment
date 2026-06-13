//
//  UniversitiesAPI.swift
//  ListingFeature
//
//  Created by M.Hashim on 12/06/2026.
//

// RESPONSIBILITIES
// ─────────────────
// • Defines the universities endpoints for NetworkKit using APIService.
// • Builds request components (path, method, headers, queryItems) for the API.

import Foundation
import NetworkKit

enum UniversitiesAPI: APIService {

    case universities(country: String)

    var path: String {
        "/search"
    }

    var method: HTTPMethod {
        .GET
    }

    var headers: [String : String]? {
        nil
    }

    var queryItems: [URLQueryItem]? {
        switch self {
        case .universities(let country):
            return [
                URLQueryItem(name: "country", value: country)
            ]
        }
    }
}
