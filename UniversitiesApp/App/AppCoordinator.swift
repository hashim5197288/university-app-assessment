//
//  AppCoordinator.swift
//  UniversitiesApp
//
//  Created by M.Hashim on 12/06/2026.
//


// RESPONSIBILITIES
// ─────────────────
// - Owns the UINavigationController (the single navigation spine).
// - Launches ListingFeature via its Router.
// - Implements 'ListingModuleDelegate' to react to university selection.
// - Launches DetailsFeature via its Router when a university is selected.
// - Implements 'DetailsModuleDelegate' to intercept the Refresh request:
//     Details taps Refresh → delegate fires here → coordinator calls
//     ListingRefreshable.refreshUniversities() → data flows back to Details.

import UIKit
import DomainKit
import ListingFeature
import DetailsFeature

@MainActor
final class AppCoordinator {

    // MARK: - Properties

    /// The app's single navigation spine, owned here.
    let navigationController: UINavigationController

    /// Handle to trigger data refresh inside ListingFeature.
    /// Obtained after `startListing()` — stored as the public protocol.
    private weak var listingRefreshable: ListingRefreshable?

    /// Keep a reference to the currently visible Details module
    /// so we can push refreshed data back after a network round-trip.
    private weak var activeDetailsReceivable: DetailsRefreshReceivable?

    // MARK: - Init

    init(navigationController: UINavigationController) {
        self.navigationController = navigationController
        navigationController.navigationBar.prefersLargeTitles = true
    }

    // MARK: - Start

    func startListing() {
        let vc = ListingRouter.makeModule(
            moduleBaseUrl: AppConfig.shared.baseURL,
            delegate: self,
            navigationController: navigationController
        )

        // The HostingViewController conforms to ListingRefreshable.
        listingRefreshable = vc as? ListingRefreshable

        navigationController.setViewControllers([vc], animated: false)
    }
}

// MARK: - ListingModuleDelegate (Navigation to Detail)

extension AppCoordinator: ListingModuleDelegate {

    func listingModule(didSelectUniversity university: University) {
        let detailsVC = DetailsRouter.makeModule(
            university: university,
            delegate: self,
            navigationController: navigationController
        )

        // Store the Details module's in-port for later refresh push.
        activeDetailsReceivable = detailsVC as? DetailsRefreshReceivable

        navigationController.pushViewController(detailsVC, animated: true)
    }
}

// MARK: - DetailsModuleDelegate (Refresh call from Detail to call 'listingRefreshable')

extension AppCoordinator: DetailsModuleDelegate {

    /// DetailsFeature tapped Refresh — delegate fires here.
    func detailsModuleDidRequestRefresh(_ module: DetailsRefreshReceivable, didReceiveUpdatedUniversity university: University) {
        Task {
            /// ListingFeature to re-fetch and update its cache.
            await listingRefreshable?.refreshUniversities()

            /// After refresh completes, try to fetch the freshly updated university from the in‑memory store by its 'id';
            /// if it’s not found (store not updated due to any failure), fall back to the original object(already displayed) otherwise apply the updated one.
            guard let updatedUniversity =
                    await UniversityStore.shared.get(id: university.id)
            else {
                module.applyRefreshedUniversity(university)
                return
            }

            module.applyRefreshedUniversity(updatedUniversity)
        }
    }
}
