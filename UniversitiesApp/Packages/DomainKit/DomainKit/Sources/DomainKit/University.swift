//
//  University.swift
//  DomainKit
//
//  Created by M.Hashim on 12/06/2026.
//


import Foundation

public struct University: Codable, Identifiable, Hashable, Sendable {

    public var id: String { "\(name)_\(country)" }

    public let name: String
    public let country: String
    public let alphaTwoCode: String
    public let stateProvince: String?
    public let domains: [String]
    public let webPages: [String]

    enum CodingKeys: String, CodingKey {
        case name
        case country
        case alphaTwoCode = "alpha_two_code"
        case stateProvince = "state-province"
        case domains
        case webPages = "web_pages"
    }
    
    public init(
        name: String,
        country: String,
        alphaTwoCode: String,
        stateProvince: String?,
        domains: [String],
        webPages: [String]
    ) {
        self.name          = name
        self.country       = country
        self.alphaTwoCode  = alphaTwoCode
        self.stateProvince = stateProvince
        self.domains       = domains
        self.webPages      = webPages
    }
}

