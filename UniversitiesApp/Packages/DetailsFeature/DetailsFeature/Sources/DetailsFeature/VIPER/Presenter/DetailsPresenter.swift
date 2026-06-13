//
//  DetailsPresenter.swift
//  DetailsFeature
//
//  Created by M.Hashim on 12/06/2026.
//

import Foundation
import Combine
import DomainKit

@MainActor
final class DetailsPresenter: ObservableObject {

    // MARK: - Published State

    @Published private(set) var university: University?
    @Published private(set) var isRefreshing: Bool = false

    // MARK: - VIPER Dependencies (set by Router)

    var interactor: DetailsPresenterToInteractorProtocol?
    var router: DetailsPresenterToRouterProtocol?
}

// MARK: - DetailsViewToPresenterProtocol

extension DetailsPresenter: DetailsViewToPresenterProtocol {

    func viewDidLoad() {
        /// call interactor to load the initial data.
        interactor?.loadUniversity()
    }

    func userTappedRefresh() {
        isRefreshing = true
        
        /// Delegate network work to the host via Router → delegate.
        guard let university else {return}
        router?.requestRefresh(currentUniversity: university)
    }
}

// MARK: - DetailsInteractorToPresenterProtocol

extension DetailsPresenter: DetailsInteractorToPresenterProtocol {

    func didLoadUniversity(_ university: University) {
        self.university = university
    }
}


// MARK: - External In-Port (Host → Presenter)

extension DetailsPresenter {

    /// Called by `DetailsHostingViewController`.
    /// Updates UI with fresh data and clears the refresh spinner.
    func applyRefreshedUniversity(_ university: University) {
        self.university = university
        isRefreshing = false
    }
}
