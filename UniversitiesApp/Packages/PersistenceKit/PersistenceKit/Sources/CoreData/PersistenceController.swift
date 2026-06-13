//
//  PersistenceController.swift
//  PersistenceKit
//
//  Created by M.Hashim on 12/06/2026.
//


import CoreData

/// Manages the CoreData . Supports in-memory store for testing.
public final class PersistenceController: @unchecked Sendable {

    // MARK: - Shared

    public static let shared = PersistenceController()

    // MARK: - Container

    public let container: NSPersistentContainer
    private let mergePolicy: NSMergePolicy = NSMergePolicy.mergeByPropertyObjectTrump

    // MARK: - Init

    public init(inMemory: Bool = false) {
        guard let modelURL = Bundle.module.url(
            forResource: "PersistenceKit",
            withExtension: "momd"
        ), let model = NSManagedObjectModel(contentsOf: modelURL) else {
            fatalError("PersistenceKit: Could not locate CoreData model.")
        }

        container = NSPersistentContainer(name: "PersistenceKit", managedObjectModel: model)

        if inMemory {
            container.persistentStoreDescriptions.first?.url = URL(fileURLWithPath: "/dev/null")
        }

        container.loadPersistentStores { _, error in
            if let error {
                fatalError("PersistenceKit: Failed to load store — \(error)")
            }
        }

        container.viewContext.automaticallyMergesChangesFromParent = true
        container.viewContext.mergePolicy = mergePolicy
    }

    // MARK: - Background Context

    /// Returns a new background context for write operations.
    public func newBackgroundContext() -> NSManagedObjectContext {
        let ctx = container.newBackgroundContext()
        ctx.mergePolicy = mergePolicy
        return ctx
    }
}
