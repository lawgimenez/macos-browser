//
//  BadgedMouseOverButton.swift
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

final class BadgedMouseOverbutton: MouseOverButton {
    private var badgeLabel: NSTextField!

        var badgeCount: Int = 0 {
            didSet {
                updateBadge()
            }
        }

        override init(frame frameRect: NSRect) {
            super.init(frame: frameRect)
            setupBadge()
        }

        required init?(coder: NSCoder) {
            super.init(coder: coder)
            setupBadge()
        }

        private func setupBadge() {
            badgeLabel = NSTextField(frame: NSRect(x: self.bounds.width - 15, y: self.bounds.height - 15, width: 20, height: 20))
            badgeLabel.isEditable = false
            badgeLabel.isBordered = false
            badgeLabel.isBezeled = false
            badgeLabel.alignment = .center
            badgeLabel.textColor = .white
            badgeLabel.backgroundColor = .clear
            badgeLabel.font = NSFont.systemFont(ofSize: 12, weight: .bold)
            badgeLabel.isHidden = true

            self.addSubview(badgeLabel)
        }

        private func updateBadge() {
            if badgeCount > 0 {
                badgeLabel.stringValue = "\(badgeCount)"
                badgeLabel.isHidden = false
            } else {
                badgeLabel.isHidden = true
            }
        }
}
