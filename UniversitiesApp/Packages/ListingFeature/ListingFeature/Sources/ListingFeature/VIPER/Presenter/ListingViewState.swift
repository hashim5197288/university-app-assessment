//
//  ListingViewState.swift
//  ListingFeature
//
//  Created by M.Hashim on 12/06/2026.
//

import Foundation
import Combine
import DomainKit

// MARK: - View State

/// Describes the complete UI state of the Listing screen.
/// The View renders exclusively from this enum
enum ListingViewState {
    case idle
    case loading
    case loaded([University])
    case error(String)
}

// MARK: - Presenter

@MainActor
final class ListingPresenter: ObservableObject {

    // MARK: - Published State (SwiftUI binds here)

    @Published private(set) var viewState: ListingViewState = .idle

    // MARK: - Dependencies

    var interactor: ListingPresenterToInteractorProtocol?
    var router: ListingPresenterToRouterProtocol?

    // MARK: - Private

    private var isFirstLoad = true
}

// MARK: - ListingViewToPresenterProtocol

extension ListingPresenter: ListingViewToPresenterProtocol {

    func viewDidLoad() {
        guard isFirstLoad else { return }
        isFirstLoad = false
        Task { await loadData() }
    }

    func userRequestedRefresh() {
        Task { await loadData() }
    }

    func userSelected(university: University) {
        router?.navigateToDetails(university: university)
    }
}

// MARK: - ListingInteractorToPresenterProtocol

extension ListingPresenter: ListingInteractorToPresenterProtocol {

    func didFetchUniversities(_ universities: [University]) {
        viewState = universities.isEmpty
        ? .error("No universities found.")
        : .loaded(universities)
    }

    func didFailFetching(error: Error) {
        viewState = .error(error.localizedDescription)
    }
}

// MARK: - ListingRefreshable (Exposed to host app)

extension ListingPresenter: ListingRefreshable {
    /// Triggered by the host coordinator when DetailsFeature's Refresh is tapped.
    func refreshUniversities() async {
        await loadData()
    }
}

// MARK: - Private Helpers

private extension ListingPresenter {

    func loadData() async {
        viewState = .loading
        guard let interactor else { return }
        await interactor.fetchUniversities()
    }
}
