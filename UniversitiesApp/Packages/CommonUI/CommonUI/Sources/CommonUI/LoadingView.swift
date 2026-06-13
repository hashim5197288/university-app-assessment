//
//  LoadingView.swift
//  CommonUI
//
//  Created by M.Hashim on 12/06/2026.
//


import SwiftUI

public struct LoadingView: View {

    private let title: String

    public init(title: String = "Loading…") {
        self.title = title
    }

    public var body: some View {
        VStack(spacing: 12) {
            ProgressView()
                .progressViewStyle(.circular)
                .scaleEffect(1.4)

            Text(title)
                .foregroundColor(.secondary)
                .font(.subheadline)
        }
    }
}
