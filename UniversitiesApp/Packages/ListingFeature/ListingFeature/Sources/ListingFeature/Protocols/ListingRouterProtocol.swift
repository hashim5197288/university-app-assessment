//
//  ListingRouterProtocol.swift
//  ListingFeature
//
//  Created by M.Hashim on 12/06/2026.
//

import UIKit
import DomainKit

// MARK: - Router (Entry Point)

public protocol ListingRouterProtocol: AnyObject {
    static func makeModule(moduleBaseUrl: String,
        delegate: ListingModuleDelegate,
        navigationController: UINavigationController
    ) -> UIViewController
}

// MARK: - Module Delegate (Listing -> Host -> Details)

/// Implemented by whoever hosts ListingFeature (the main-app coordinator).
public protocol ListingModuleDelegate: AnyObject {

    /// The user tapped a university row; the host should push DetailsFeature.
    /// - Parameter university: The fully-hydrated domain model to hand off.
    func listingModule(didSelectUniversity university: University)
}

// MARK: - Refresh Trigger (Details -> Listing)

public protocol ListingRefreshable: AnyObject {

    /// Triggers a fresh data load, updates the cache, and publishes the new
    func refreshUniversities() async
}
