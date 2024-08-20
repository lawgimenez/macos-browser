//
//  FreemiumOnboardingContainerView.swift
//
//  Copyright © 2024 DuckDuckGo. All rights reserved.
//
//  Licensed under the Apache License, Version 2.0 (the "License");
//  you may not use this file except in compliance with the License.
//  You may obtain a copy of the License at
//
//  http://www.apache.org/licenses/LICENSE-2.0
//
//  Unless required by applicable law or agreed to in writing, software
//  distributed under the License is distributed on an "AS IS" BASIS,
//  WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
//  See the License for the specific language governing permissions and
//  limitations under the License.
//

import SwiftUI
import SwiftUIExtensions

struct FreemiumOnboardingContainerView: View {

    @ObservedObject private var model: FreemiumOnboardingViewModel

    init(model: FreemiumOnboardingViewModel) {
        self.model = model
    }

    var body: some View {
            VStack(spacing: 0) {
                // Title
                Text("Terms and Conditions")
                    .font(.headline)
                    .padding(.top, 20)

                // Main Content
                ScrollView {
                    switch model.state {
                    case .pirTerms:
                        Text("Lots of text here")
                                            .padding([.leading, .trailing], 20)
                                            .padding(.top, 10)
                                            .multilineTextAlignment(.leading)
                    }
                }

                HStack {
                    Spacer()
                    Button(action: { model.closeAction() }) {
                        Text("Cancel")
                    }

                    Button(action: { model.proceedAction() }) {
                        Text("Agree and Continue")
                    }
                    .buttonStyle(DefaultActionButtonStyle(enabled: true))
                }
                .padding()
                .padding(.bottom, 20)
            }
            .cornerRadius(16)
            .padding()
        }
}

#Preview {
    FreemiumOnboardingContainerView(model: FreemiumOnboardingViewModel())
}
