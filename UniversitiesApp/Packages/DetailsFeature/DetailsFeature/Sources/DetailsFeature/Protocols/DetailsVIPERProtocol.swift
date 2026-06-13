//
//  DetailsVIPERContracts.swift
//  DetailsFeature
//
//  Created by M.Hashim on 12/06/2026.
//


import DomainKit

// MARK: - View → Presenter
@MainActor
protocol DetailsViewToPresenterProtocol: AnyObject {
    /// Called once when the hosting view controller loads.
    func viewDidLoad()
    /// Called when the user taps the Refresh button.
    func userTappedRefresh()
}

// MARK: - Presenter → Interactor
@MainActor
protocol DetailsPresenterToInteractorProtocol: AnyObject {
    /// No network call from Details — the Interactor only handles
    /// local business logic (formatting, validation, etc.).
    func loadUniversity()
}

// MARK: - Interactor → Presenter
@MainActor
protocol DetailsInteractorToPresenterProtocol: AnyObject {
    /// Respond with the prepared display model.
    func didLoadUniversity(_ university: University)
}

// MARK: - Presenter → Router
@MainActor
protocol DetailsPresenterToRouterProtocol: AnyObject {
    /// Ask the Router to propagate the refresh request to the host delegate.
    func requestRefresh(currentUniversity: University)
}
