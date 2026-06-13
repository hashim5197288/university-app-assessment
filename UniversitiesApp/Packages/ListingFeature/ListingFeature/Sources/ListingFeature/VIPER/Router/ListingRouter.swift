//
//  ListingRouter.swift
//  ListingFeature
//
//  Created by M.Hashim on 12/06/2026.
//

// RESPONSIBILITIES
// ─────────────────
// - Creates all VIPER components and wires their dependencies.
// - Owns the UINavigationController reference for pushing Details.
// - Delegates cross-module navigation back to the host via `ListingModuleDelegate`.
// - Exposes `ListingRefreshable` so the host can trigger a refresh from outside
//   (when the Details screen's Refresh button is tapped).

import UIKit
import DomainKit
import NetworkKit

public final class ListingRouter: @MainActor ListingRouterProtocol {

    // MARK: - Stored Properties
    private weak var moduleDelegate: ListingModuleDelegate?
    private weak var navigationController: UINavigationController?
    private let presenter: ListingPresenter

    // MARK: - Init

    private init(
        presenter: ListingPresenter,
        moduleDelegate: ListingModuleDelegate,
        navigationController: UINavigationController
    ) {
        self.presenter = presenter
        self.moduleDelegate = moduleDelegate
        self.navigationController = navigationController
    }

    // MARK: - ListingRouterProtocol
    
    @MainActor
    public static func makeModule(moduleBaseUrl: String,
        delegate: ListingModuleDelegate,
        navigationController: UINavigationController
    ) -> UIViewController {
        let interactor = ListingInteractor(network: NetworkClient(baseURL: moduleBaseUrl))
        let presenter  = ListingPresenter()
        let router     = ListingRouter(
            presenter: presenter,
            moduleDelegate: delegate,
            navigationController: navigationController
        )

        presenter.interactor = interactor
        presenter.router     = router
        interactor.presenter = presenter

        // Embed SwiftUI view in a UIHostingController
        let swiftUIView = ListingView(presenter: presenter)
        let hostingVC   = ListingHostingViewController(
            rootView: swiftUIView,
            presenter: presenter
        )
        return hostingVC
    }

}

// MARK: - ListingPresenterToRouterProtocol (internal navigation)

extension ListingRouter: ListingPresenterToRouterProtocol {

    /// Called by the Presenter when a university row is tapped.
    func navigateToDetails(university: University) {
        moduleDelegate?.listingModule(didSelectUniversity: university)
    }
}

