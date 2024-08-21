//
//  FreemiumOnboardingViewModel.swift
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

import Foundation

protocol FreemiumOnboardingViewModelDelegate: AnyObject {
    func dismissFreemiumView()
    func openFreemiumPIR()
}

final class FreemiumOnboardingViewModel: ObservableObject {

    enum State {
        case pirTerms
    }

    @Published var state: State

    weak var delegate: FreemiumOnboardingViewModelDelegate?

    init(state: State = .pirTerms) {
        self.state = state
    }

    func closeAction() {
        delegate?.dismissFreemiumView()
    }

    func proceedAction() {
        switch state {
        case .pirTerms:
            // TODO: Set Freemium State here, either directly or via delegete
            // ...
            delegate?.openFreemiumPIR()
            break
        }
        delegate?.dismissFreemiumView()
    }
}
