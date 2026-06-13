//
//  DetailsView.swift
//  DetailsFeature
//
//  Created by M.Hashim on 12/06/2026.
//

import SwiftUI
import DomainKit
import CommonUI

public struct DetailsView: View {

    // MARK: - Dependencies

    @ObservedObject var presenter: DetailsPresenter

    // MARK: - Body

    public var body: some View {
        ScrollView {
            if let university = presenter.university {
                content(for: university)
                    .padding(.horizontal, 20)
                    .padding(.top, 16)
            } else {
                CommonUI.LoadingView(title: "Loading Details...")
            }
        }
        .safeAreaInset(edge: .bottom) {
            refreshButton
        }
    }
}

// MARK: - Subviews

private extension DetailsView {

    //MARK: Main content

    func content(for university: University) -> some View {
        VStack(alignment: .leading, spacing: 24) {
            // University Name — no truncation per spec
            Text(university.name)
                .font(.title2)
                .fontWeight(.bold)
                .fixedSize(horizontal: false, vertical: true)

            Divider()

            // Info rows
            Group {
                infoRow(
                    icon: "flag.fill",
                    label: "Country",
                    value: university.country
                )
                infoRow(
                    icon: "mappin.and.ellipse",
                    label: "State / Province",
                    value: university.stateProvince ?? "—"
                )
                infoRow(
                    icon: "globe",
                    label: "Country Code",
                    value: university.alphaTwoCode
                )
            }

            if !university.domains.isEmpty {
                Divider()
                sectionHeader("Domains")
                ForEach(university.domains, id: \.self) { domain in
                    Label(domain, systemImage: "at")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
            }

            if !university.webPages.isEmpty {
                Divider()
                sectionHeader("Web Pages")
                ForEach(university.webPages, id: \.self) { url in
                    if let link = URL(string: url) {
                        Link(destination: link) {
                            Label(url, systemImage: "link")
                                .font(.subheadline)
                                // Full URL — no truncation per spec
                                .fixedSize(horizontal: false, vertical: true)
                        }
                    } else {
                        Label(url, systemImage: "link")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                }
            }

            Spacer(minLength: 80)
        }
    }

    //MARK: Info Row

    func infoRow(icon: String, label: String, value: String) -> some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: icon)
                .foregroundColor(.accentColor)
                .frame(width: 22)
            VStack(alignment: .leading, spacing: 2) {
                Text(label)
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .textCase(.uppercase)
                Text(value)
                    .font(.body)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
    }

    //MARK: Section Header

    func sectionHeader(_ title: String) -> some View {
        Text(title)
            .font(.caption)
            .foregroundColor(.secondary)
            .textCase(.uppercase)
            .padding(.bottom, 2)
    }

    // MARK: - Refresh Button

    var refreshButton: some View {
        Button {
            presenter.userTappedRefresh()
        } label: {
            HStack(spacing: 8) {
                if presenter.isRefreshing {
                    ProgressView()
                        .progressViewStyle(.circular)
                        .tint(.white)
                        .scaleEffect(0.8)
                } else {
                    Image(systemName: "arrow.clockwise")
                }
                Text(presenter.isRefreshing ? "Refreshing…" : "Refresh")
                    .fontWeight(.semibold)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 14)
            .background(presenter.isRefreshing ? Color.gray : Color.accentColor)
            .foregroundColor(.white)
            .cornerRadius(12)
            .padding(.horizontal, 20)
            .padding(.bottom, 8)
        }
        .disabled(presenter.isRefreshing)
        .animation(.easeInOut(duration: 0.2), value: presenter.isRefreshing)
    }
}
