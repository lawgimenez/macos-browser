//
//  PromotionView.swift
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

final class PromotionViewModel: ObservableObject {

    let image: NSImage
    let description: String
    let proceedButtonText: String
    let proceedAction: () -> Void
    let closeAction: () -> Void

    init(image: NSImage, description: String, proceedButtonText: String, proceedAction: @escaping () -> Void, closeAction: @escaping () -> Void) {
        self.image = image
        self.description = description
        self.proceedButtonText = proceedButtonText
        self.proceedAction = proceedAction
        self.closeAction = closeAction
    }
}

extension PromotionViewModel {
    static var freemiumPIR: PromotionViewModel {
        let image = NSImage.gift96.resized(to: NSSize(width: 48, height: 48))!
        let description = "Find out what brokers have your personal information with a free scan."
        let actionButtonText = "Free Scan"

        return PromotionViewModel(image: image,
                                  description: description,
                                  proceedButtonText: actionButtonText,
                                  proceedAction: {},
                                  closeAction: {})
    }
}

extension HomePage.Views {

    struct PromotionView: View {

        @EnvironmentObject var model: PromotionViewModel

        var body: some View {
            HStack {
                Image(nsImage: model.image)
                Spacer()
                Text(model.description)
                Spacer()
                Button(action: {
                    model.proceedAction()
                }) {
                    Text(model.proceedButtonText)
                        .padding(5)
                }
                .font(.title3)
                CloseButton(icon: .close) {
                    model.closeAction()
                }
            }
            .padding(20)
            .background(Color.blackWhite4)
            .roundedBorder()
        }
    }
}

#Preview {
    HomePage.Views.PromotionView()
        .environmentObject(PromotionViewModel.freemiumPIR)
}
