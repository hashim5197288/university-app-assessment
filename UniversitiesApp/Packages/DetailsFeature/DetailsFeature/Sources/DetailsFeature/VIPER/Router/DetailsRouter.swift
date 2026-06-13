//
//  DetailsRouter.swift
//  DetailsFeature
//
//  Created by M.Hashim on 12/06/2026.
//

// RESPONSIBILITIES
// ─────────────────
// • Creates all VIPER components and wires their dependencies.
// • Translates the Presenter's refresh request into a delegate call
//   back to the host app — Details never knows about NetworkKit.
// • Conforms to `DetailsRefreshReceivable` so the host can push
//   updated university data back after a refresh cycle.

import UIKit
import DomainKit

public final class DetailsRouter: @MainActor DetailsRouterProtocol {

    // MARK: - Stored Properties

    private weak var moduleDelegate: DetailsModuleDelegate?
    private weak var navigationController: UINavigationController?
    private let presenter: DetailsPresenter

    // MARK: - Init

    private init(
        presenter: DetailsPresenter,
        moduleDelegate: DetailsModuleDelegate,
        navigationController: UINavigationController
    ) {
        self.presenter = presenter
        self.moduleDelegate = moduleDelegate
        self.navigationController = navigationController
    }

    // MARK: - DetailsRouterProtocol

    @MainActor
    public static func makeModule(
        university: University,
        delegate: DetailsModuleDelegate,
        navigationController: UINavigationController
    ) -> UIViewController {
        
        let interactor = DetailsInteractor(university: university)
        let presenter  = DetailsPresenter()
        let router     = DetailsRouter(
            presenter: presenter,
            moduleDelegate: delegate,
            navigationController: navigationController
        )

        presenter.interactor = interactor
        presenter.router     = router
        interactor.presenter = presenter

        // Embed SwiftUI view in UIHostingController
        let swiftUIView = DetailsView(presenter: presenter)
        let hostingVC   = DetailsHostingViewController(
            rootView: swiftUIView,
            presenter: presenter,
            router: router
        )

        return hostingVC
    }
}

// MARK: - DetailsPresenterToRouterProtocol

extension DetailsRouter: DetailsPresenterToRouterProtocol {

    /// Presenter calls this when Refresh is tapped.
    func requestRefresh(currentUniversity: University) {
        guard let vc = navigationController?.topViewController as? DetailsHostingViewController else {
            return
        }
        moduleDelegate?.detailsModuleDidRequestRefresh(vc, didReceiveUpdatedUniversity: currentUniversity)
    }
}
