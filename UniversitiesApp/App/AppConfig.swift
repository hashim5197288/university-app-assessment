//
//  AppConfig.swift
//  UniversitiesApp
//
//  Created by M.Hashim on 12/06/2026.
//

import Foundation

final class AppConfig {
    static let shared = AppConfig()

    private init() {}

    var baseURL: String {
        Bundle.main.object(forInfoDictionaryKey: "BASE_URL") as? String ?? ""
    }
}
