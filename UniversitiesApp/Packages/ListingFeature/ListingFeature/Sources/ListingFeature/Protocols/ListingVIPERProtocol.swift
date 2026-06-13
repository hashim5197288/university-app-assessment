//
//  ListingVIPERProtocol.swift
//  ListingFeature
//
//  Created by M.Hashim on 12/06/2026.
//

import UIKit
import DomainKit

// MARK: - View -> Presenter

@MainActor
protocol ListingViewToPresenterProtocol: AnyObject {
    /// Called once when the view appears for the first time.
    func viewDidLoad()
    /// Called when the user try to refresh the list.
    func userRequestedRefresh()
    /// Called when the user taps a row.
    func userSelected(university: University)
}

// MARK: - Presenter -> Interactor
@MainActor
protocol ListingPresenterToInteractorProtocol: AnyObject {
    /// Fetch the university list (network-first, cache-fallback).
    func fetchUniversities() async
}

// MARK: - Interactor → Presenter

/// Callbacks the Interactor fires back on the Presenter after async work.
@MainActor
protocol ListingInteractorToPresenterProtocol: AnyObject {
    /// Successful fetch/cache read.
    func didFetchUniversities(_ universities: [University])
    /// Hard failure with no cached data available.
    func didFailFetching(error: Error)
}

// MARK: - Presenter -> Router

protocol ListingPresenterToRouterProtocol: AnyObject {
    /// Push the Details module for the selected university.
    func navigateToDetails(university: University)
}
