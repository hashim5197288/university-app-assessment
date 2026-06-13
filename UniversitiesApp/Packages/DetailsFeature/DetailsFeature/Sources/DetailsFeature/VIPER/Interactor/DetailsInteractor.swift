//
//  DetailsInteractor.swift
//  DetailsFeature
//
//  Created by M.Hashim on 12/06/2026.
//

import Foundation
import DomainKit

final class DetailsInteractor: DetailsPresenterToInteractorProtocol {

    // MARK: - Dependencies

    weak var presenter: DetailsInteractorToPresenterProtocol?

    // MARK: - State

    private var currentUniversity: University

    // MARK: - Init

    init(university: University) {
        self.currentUniversity = university
    }

    // MARK: - DetailsPresenterToInteractorProtocol

    func loadUniversity() {
        presenter?.didLoadUniversity(currentUniversity)
    }
}
