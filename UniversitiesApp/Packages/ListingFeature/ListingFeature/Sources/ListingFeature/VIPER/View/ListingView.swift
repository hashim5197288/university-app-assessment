//
//  ListingView.swift
//  ListingFeature
//
//  Created by M.Hashim on 12/06/2026.
//

import SwiftUI
import DomainKit
import CommonUI

public struct ListingView: View {

    // MARK: - Dependencies

    /// The Presenter is the single source of truth.
    /// `@ObservedObject` because the HostingController owns the Presenter lifetime.
    @ObservedObject var presenter: ListingPresenter

    // MARK: - Body

    public var body: some View {
        Group {
            switch presenter.viewState {
            case .idle:
                Color.clear

            case .loading:
                CommonUI.LoadingView()

            case .loaded(let universities):
                universityList(universities)

            case .error(let message):
                CommonUI.ErrorView(message: message) {
                    presenter.userRequestedRefresh()
                }
                
            }
        }
    }
}

// MARK: - Subviews

private extension ListingView {

    func universityList(_ universities: [University]) -> some View {
        List(universities) { university in
            UniversityRowView(university: university)
                .contentShape(Rectangle())
                .onTapGesture {
                    presenter.userSelected(university: university)
                }
                .listRowSeparator(.visible)
        }
        .listStyle(.plain)
        .refreshable {
            await Task { presenter.userRequestedRefresh() }.value
        }
    }
}

// MARK: - Row View

private struct UniversityRowView: View {

    let university: University

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(university.name)
                .font(.body)
                .fontWeight(.medium)
                // Spec: no ellipsis — allow wrapping to as many lines as needed.
                .fixedSize(horizontal: false, vertical: true)
            
            Text(university.stateProvince.map { "\($0), \(university.country)" } ?? university.country)
                .font(.caption2)
                .foregroundColor(Color(.tertiaryLabel))
        }
        .padding(.vertical, 6)
    }
}


