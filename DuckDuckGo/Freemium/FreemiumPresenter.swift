//
//  FreemiumPresenter.swift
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

// TODO: Use `FreemiumState` in place of `Bool` in this type

protocol FreemiumPresenter {
    static func showFreemiumPIR(freemiumState: Bool)
}

struct DefaultFreemiumPresenter: FreemiumPresenter {

    @MainActor
    static func showFreemiumPIR(freemiumState: Bool) {
        if freemiumState {
            // Show PIR tab
        } else  {
            // Onboard (i.e Ts and Cs)
            showFreemiumPIROnboarding()
        }
    }
}

private extension DefaultFreemiumPresenter {

    @MainActor
    static func showFreemiumPIROnboarding() {

        guard let windowController = WindowControllersManager.shared.lastKeyMainWindowController,
              windowController.window?.isKeyWindow == true else {
            return
        }

        let viewController = FreemiumOnboardingViewController()

        windowController.mainViewController.beginSheet(viewController)
    }
}
