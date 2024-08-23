//
//  PIRScanStatusObserver.swift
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
import GRDB

protocol PIRScanStatusObserverClient {
    func scanProgress(withResultCount resultCount: Int)
}

protocol PIRScanStatusObserver {
    func registerClient(_ client: PIRScanStatusObserverClient)
}

final class DefaultPIRScanStatusObserver: PIRScanStatusObserver {

    init() {
        Task {
            try await Task.sleep(nanoseconds: 1000000)
            DefaultPIRDatabaseObserver().add(observer: self)
        }
    }

    func registerClient(_ client: PIRScanStatusObserverClient) {}
}

extension DefaultPIRScanStatusObserver: TransactionObserver {

    func databaseDidChange(with event: GRDB.DatabaseEvent) {

    }

    func observes(eventsOfKind eventKind: GRDB.DatabaseEventKind) -> Bool {
        eventKind.tableName == "scanHistoryEvent"
    }

    func databaseDidCommit(_ db: GRDB.Database) {

    }

    func databaseDidRollback(_ db: GRDB.Database) {

    }
}
