//
//  UniversityRepository.swift
//  PersistenceKit
//
//  Created by M.Hashim on 12/06/2026.
//


import CoreData
import DomainKit

/// CoreData-backed repository for `University` records.
///
/// Usage:
/// let repo = UniversityRepository()
///
/// // On successful API response — overwrite local cache
/// try await repo.save(universities)
///
/// // On API failure — load from cache
/// let cached = try await repo.fetchAll()

public final class UniversityRepository: RepositoryProtocol, @unchecked Sendable {

    // MARK: - Dependencies

    private let controller: PersistenceController

    // MARK: - Init

    public init(controller: PersistenceController = .shared) {
        self.controller = controller
    }

    // MARK: - RepositoryProtocol

    /// Replaces all stored universities with the new array.
    /// Runs entirely on a background context — safe to call from any actor.
    public func save(_ entities: [University]) async throws {
        let context = controller.newBackgroundContext()
        try await context.perform {
            // Delete all existing records
            let deleteRequest = NSBatchDeleteRequest(
                fetchRequest: UniversityEntity.fetchRequest() as! NSFetchRequest<NSFetchRequestResult>
            )
            try context.execute(deleteRequest)

            // Insert fresh records
            for university in entities {
                let entity = UniversityEntity(context: context)
                entity.populate(from: university)
            }

            try context.save()
        }
    }

    /// Fetches all cached universities. Returns `[]` if the store is empty.
    public func fetchAll() async throws -> [University] {
        let context = controller.container.viewContext
        return try await context.perform {
            let request = UniversityEntity.fetchRequest()
            request.sortDescriptors = [
                NSSortDescriptor(keyPath: \UniversityEntity.name, ascending: true)
            ]
            let entities = try context.fetch(request)
            return entities.map { $0.toDomain() }
        }
    }
}
