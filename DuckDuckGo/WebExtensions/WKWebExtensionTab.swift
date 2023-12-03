//
//  WKWebExtensionTab.swift
//
//  Copyright © 2023 DuckDuckGo. All rights reserved.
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
import WebKit

extension Tab: _WKWebExtensionTab {

    func window(for context: _WKWebExtensionContext) -> _WKWebExtensionWindow? {
        return nil
    }

    func parentTab(for context: _WKWebExtensionContext) -> _WKWebExtensionTab? {
        return nil
    }

    func setParent(_ parentTab: _WKWebExtensionTab?, for context: _WKWebExtensionContext) async throws {
        
    }

    func mainWebView(for context: _WKWebExtensionContext) -> WKWebView? {
        return nil
    }

    func webViews(for context: _WKWebExtensionContext) -> [WKWebView] {
        return []
    }

    func tabTitle(for context: _WKWebExtensionContext) -> String? {
        return nil
    }

    func isPinned(for context: _WKWebExtensionContext) -> Bool {
        return false
    }

    func pin(for context: _WKWebExtensionContext) async throws {

    }

    func unpin(for context: _WKWebExtensionContext) async throws {

    }

    func isReaderModeAvailable(for context: _WKWebExtensionContext) -> Bool {
        return false
    }

    func isShowingReaderMode(for context: _WKWebExtensionContext) -> Bool {
        return false
    }

    func toggleReaderMode(for context: _WKWebExtensionContext) async throws {
        
    }

    func isAudible(for context: _WKWebExtensionContext) -> Bool {
        return false
    }

    func isMuted(for context: _WKWebExtensionContext) -> Bool {
        return false
    }

    func mute(for context: _WKWebExtensionContext) async throws {

    }

    func unmute(for context: _WKWebExtensionContext) async throws {

    }

    func size(for context: _WKWebExtensionContext) -> CGSize {
        return CGSize.zero
    }

    func zoomFactor(for context: _WKWebExtensionContext) -> Double {
        return 0.0
    }

    func setZoomFactor(_ zoomFactor: Double, for context: _WKWebExtensionContext) async throws {

    }

    func url(for context: _WKWebExtensionContext) -> URL? {
        return nil
    }

    func pendingURL(for context: _WKWebExtensionContext) -> URL? {
        return nil
    }

    func isLoadingComplete(for context: _WKWebExtensionContext) -> Bool {
        return true
    }

    func detectWebpageLocale(for context: _WKWebExtensionContext) async throws -> Locale? {
        return nil
    }

    func load(_ url: URL, for context: _WKWebExtensionContext) async throws {

    }

    func reload(for context: _WKWebExtensionContext) async throws {

    }

    func reloadFromOrigin(for context: _WKWebExtensionContext) async throws {

    }

    func goBack(for context: _WKWebExtensionContext) async throws {

    }

    func goForward(for context: _WKWebExtensionContext) async throws {

    }

    func activate(for context: _WKWebExtensionContext) async throws {

    }

    func isSelected(for context: _WKWebExtensionContext) -> Bool {
        return false
    }

    func select(for context: _WKWebExtensionContext) async throws {

    }

    func deselect(for context: _WKWebExtensionContext) async throws {

    }

    func duplicate(for context: _WKWebExtensionContext, with options: _WKWebExtensionTabCreationOptions) async throws -> _WKWebExtensionTab? {
        return nil
    }

    func close(for context: _WKWebExtensionContext) async throws {

    }
}
