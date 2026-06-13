//
//  ListingInteractor.swift
//  ListingFeature
//
//  Created by M.Hashim on 12/06/2026.
//

import Foundation
import DomainKit
import NetworkKit
import PersistenceKit

@MainActor
final class ListingInteractor: ListingPresenterToInteractorProtocol {

    // MARK: - Dependencies

    weak var presenter: ListingInteractorToPresenterProtocol?
    private let network: NetworkClient
    private let repository: any RepositoryProtocol
    
    // MARK: - init
    
    init(network: NetworkClient,
         repository: any RepositoryProtocol = UniversityRepository()) {
            self.network = network
            self.repository = repository
        }

    // MARK: - ListingPresenterToInteractorProtocol

    /// Fetch the university list.
    func fetchUniversities() async {
        do {
            let universities: [University] = try await network.request(
                UniversitiesAPI.universities(country: "United Arab Emirates")
            )
            // Deliver Api data
            await deliver(universities)
            
            // Save to CoreData
            do {
                try await repository.save(universities)
                print("Api Successfull..[PersistenceKit] \(universities.count) universities saved to CoreData")
            } catch {
                print("[PersistenceKit] Save failed but ignored — \(error.localizedDescription)")
            }
            
        } catch {
            print("[NetworkKit] API failed — \(error.localizedDescription)")
            do {
                let cached = try await repository.fetchAll()
                guard !cached.isEmpty else {
                    print("[PersistenceKit] CoreData empty — no fallback available")
                    presenter?.didFailFetching(error: error)
                    return
                }
                print("[PersistenceKit] Loaded \(cached.count) universities from CoreData cache")
                await deliver(cached)
            } catch {
                print("[PersistenceKit] CoreData fetch also failed — \(error.localizedDescription)")
                presenter?.didFailFetching(error: error)
            }
        }
    }
    
    private func deliver(_ universities: [University]) async {
        await UniversityStore.shared.set(universities)
        presenter?.didFetchUniversities(universities)
    }
}
