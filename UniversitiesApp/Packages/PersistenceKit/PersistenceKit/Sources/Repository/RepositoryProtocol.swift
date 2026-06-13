//
//  RepositoryProtocol.swift
//  PersistenceKit
//
//  Created by M.Hashim on 12/06/2026.
//
import DomainKit

/// A generic repository protocl for persistence operations.
/// Only exposes what callers actually need 
public protocol RepositoryProtocol: Sendable {

    /// Overwrites the entire local store with the provided records.
    func save(_ entities: [University]) async throws

    /// Returns all persisted records, or an empty array if none exist.
    func fetchAll() async throws -> [University]
}
