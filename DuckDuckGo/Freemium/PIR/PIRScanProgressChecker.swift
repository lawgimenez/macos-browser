//
//  PIRScanProgressChecker.swift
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
import DataBrokerProtection

protocol PIRScanProgressChecker {

}

final class DefaultPIRScanProgressChecker: PIRScanProgressChecker {

    private let dataManager: DataBrokerProtectionDataManaging
    private let onScanComplete: () -> Void

    init(dataManager: DataBrokerProtectionDataManaging = DataBrokerProtectionDataManager(pixelHandler: DataBrokerProtectionPixelsHandler()), onScanComplete: @escaping () -> Void) {
        self.dataManager = dataManager
        self.onScanComplete = onScanComplete
        pollForScanStatus()
    }

    func pollForScanStatus() {
        Task {
            var scanComplete = false
            repeat {
                let brokerProfileQueryData = try? self.dataManager.fetchBrokerProfileQueryData(ignoresCache: true)
                try? await Task.sleep(nanoseconds: 5000000000)

                guard let brokerProfileQueryData = brokerProfileQueryData else { continue }

                let count = BrokerProfileQueryData.scansComplete(from: brokerProfileQueryData)
                scanComplete = count > 5 ? true : false
            } while !scanComplete
            onScanComplete()
        }
    }
}
