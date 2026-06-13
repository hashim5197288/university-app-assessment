//
//  DetailsRouterProtocol.swift
//  DetailsFeature
//
//  Created by M.Hashim on 12/06/2026.
//

import UIKit
import DomainKit

// MARK: - Router (Entry Point)

public protocol DetailsRouterProtocol: AnyObject {

    static func makeModule(
        university: University,
        delegate: DetailsModuleDelegate,
        navigationController: UINavigationController
    ) -> UIViewController
}

// MARK: - Module Delegate (Details -> Host)

/// Implemented by whoever hosts DetailsFeature (the main-app coordinator).
/// Called when the user taps Refresh — the host must forward this to
/// `ListingRefreshable.refreshUniversities()`.
/// DetailsFeature is deliberately unaware of NetworkKit and ListingFeature.
/// The data flows: Details → delegate → host coordinator → ListingRefreshable → Interactor.
public protocol DetailsModuleDelegate: AnyObject {

    /// The user requested a data refresh from the Details screen.
    /// The host should call `ListingRefreshable.refreshUniversities()` and then
    /// university: presented university on Detail..
    func detailsModuleDidRequestRefresh(_ module: DetailsRefreshReceivable, didReceiveUpdatedUniversity university: University)
}

// MARK: - Refresh Receiver (In-port: Host → Details)

/// Exposed by the Details module so the host app can push updated data back
/// after a refresh cycle completes.
@MainActor
public protocol DetailsRefreshReceivable: AnyObject {

    /// Update the displayed university with fresh data from the host.
    func applyRefreshedUniversity(_ university: University)
}
