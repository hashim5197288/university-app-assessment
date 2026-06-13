//
//  UniversityStore.swift
//  DomainKit
//
//  Created by M.Hashim on 12/06/2026.
//

// RESPONSIBILITIES
// ────────────────
// • Acts as a lightweight, in-memory domain store for University model shared across modules.
// • Provides a single, concurrency-safe access point (actor) to set, read all, or look up by id.
// • Bridges refreshed data from ListingFeature to DetailsFeature.

public actor UniversityStore {

    public static let shared = UniversityStore()

    private var universities: [University] = []

    public func set(_ list: [University]) {
        universities = list
    }

    public func getAll() -> [University] {
        universities
    }

    public func get(id: String) -> University? {
        universities.first { $0.id == id }
    }
}
