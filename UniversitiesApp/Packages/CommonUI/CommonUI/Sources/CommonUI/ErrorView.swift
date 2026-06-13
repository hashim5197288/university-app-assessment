//
//  ErrorView.swift
//  CommonUI
//
//  Created by M.Hashim on 12/06/2026.
//


import SwiftUI

public struct ErrorView: View {

    private let title: String
    private let message: String
    private let systemImage: String
    private let buttonTitle: String
    private let retryAction: () -> Void

    public init(
        title: String = "Something went wrong",
        message: String,
        systemImage: String = "wifi.exclamationmark",
        buttonTitle: String = "Try Again",
        retryAction: @escaping () -> Void
    ) {
        self.title = title
        self.message = message
        self.systemImage = systemImage
        self.buttonTitle = buttonTitle
        self.retryAction = retryAction
    }

    public var body: some View {
        VStack(spacing: 20) {

            Image(systemName: systemImage)
                .font(.system(size: 52))
                .foregroundColor(.secondary)

            Text(title)
                .font(.headline)

            Text(message)
                .font(.subheadline)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 32)

            Button {
                retryAction()
            } label: {
                Text(buttonTitle)
                    .font(.headline)
                    .padding(.horizontal, 32)
                    .padding(.vertical, 12)
                    .background(Color.accentColor)
                    .foregroundColor(.white)
                    .cornerRadius(10)
            }
        }
    }
}