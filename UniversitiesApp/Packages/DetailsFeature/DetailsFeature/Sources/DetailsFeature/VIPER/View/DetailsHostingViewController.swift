//
//  DetailsHostingViewController.swift
//  DetailsFeature
//
//  Created by M.Hashim on 13/06/2026.
//

import UIKit
import SwiftUI
import DomainKit


@MainActor
public final class DetailsHostingViewController: UIHostingController<DetailsView>, DetailsRefreshReceivable {

    // MARK: - Properties

    private let presenter: DetailsPresenter
    private let router: DetailsRouter

    // MARK: - Init

    init(rootView: DetailsView, presenter: DetailsPresenter, router: DetailsRouter) {
        self.presenter = presenter
        self.router    = router
        super.init(rootView: rootView)
    }

    @MainActor required dynamic init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) is not supported")
    }

    // MARK: - Lifecycle

    public override func viewDidLoad() {
        super.viewDidLoad()
        title = "Details"
        navigationItem.largeTitleDisplayMode = .never
        presenter.viewDidLoad()
    }

    // MARK: - DetailsRefreshReceivable

    /// Called by the host coordinator after the fresh data arrives from Listing.
    public func applyRefreshedUniversity(_ university: University) {
        Task { @MainActor in
            presenter.applyRefreshedUniversity(university)
        }
    }
}
