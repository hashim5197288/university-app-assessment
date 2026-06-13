//
//  ListingHostingViewController.swift
//  ListingFeature
//
//  Created by M.Hashim on 13/06/2026.
//

import UIKit
import SwiftUI
import DomainKit
import NetworkKit

public final class ListingHostingViewController: UIHostingController<ListingView>, ListingRefreshable {

    // MARK: - Properties

    private let presenter: ListingPresenter

    // MARK: - Init

    init(rootView: ListingView, presenter: ListingPresenter) {
        self.presenter = presenter
        super.init(rootView: rootView)
    }
    

    @MainActor required dynamic init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) is not supported")
    }

    // MARK: - Lifecycle

    public override func viewDidLoad() {
        super.viewDidLoad()
        title = "Universities"
        navigationItem.largeTitleDisplayMode = .always
        presenter.viewDidLoad()
    }

    // MARK: - ListingRefreshable

    /// Called by the host coordinator when DetailsFeature fires its refresh delegate.
    public func refreshUniversities() async {
        await presenter.refreshUniversities()
    }
}
