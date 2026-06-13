//
//  UniversityEntity.swift
//  PersistenceKit
//
//  Created by M.Hashim on 12/06/2026.
//


import CoreData
import DomainKit

/// NSManagedObject representation of a University stored in CoreData.
@objc(UniversityEntity)
final class UniversityEntity: NSManagedObject {

    @NSManaged var name: String
    @NSManaged var country: String
    @NSManaged var alphaTwoCode: String
    @NSManaged var stateProvince: String?
    @NSManaged var domains: NSArray
    @NSManaged var webPages: NSArray
}

// MARK: - Fetch Request

extension UniversityEntity {
    @nonobjc static func fetchRequest() -> NSFetchRequest<UniversityEntity> {
        NSFetchRequest<UniversityEntity>(entityName: "UniversityEntity")
    }
}

// MARK: - Mapping

extension UniversityEntity {

    /// Populates entity fields from a domain `University`.
    func populate(from university: University) {
        name          = university.name
        country       = university.country
        alphaTwoCode  = university.alphaTwoCode
        stateProvince = university.stateProvince
        domains       = university.domains as NSArray
        webPages      = university.webPages as NSArray
    }

    /// Converts the entity back to a domain `University`.
    func toDomain() -> University {
        University(name:          name,
            country:       country,
            alphaTwoCode:  alphaTwoCode,
            stateProvince: stateProvince,
            domains:       domains as? [String] ?? [],
            webPages:      webPages as? [String] ?? []
        )
    }
}
