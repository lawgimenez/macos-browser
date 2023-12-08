//
//  WebExtensionManager.swift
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
import Common
import WebKit

protocol WebExtensionManaging {

    func didOpenWindow(_ window: _WKWebExtensionWindow)
    func didCloseWindow(_ window: _WKWebExtensionWindow)
    func didFocusWindow(_ window: _WKWebExtensionWindow)
    func didOpenTab(_ tab: _WKWebExtensionTab)
    func didCloseTab(_ tab: _WKWebExtensionTab, windowIsClosing: Bool)
    func didActivateTab(_ tab: _WKWebExtensionTab, previousActiveTab: _WKWebExtensionTab?)
    func didSelectTabs(_ tabs: [_WKWebExtensionTab])
    func didDeselectTabs(_ tabs: [_WKWebExtensionTab])
    func didMoveTab(_ tab: _WKWebExtensionTab, from oldIndex: Int, in oldWindow: _WKWebExtensionWindow)
    func didReplaceTab(_ oldTab: _WKWebExtensionTab, with tab: _WKWebExtensionTab)
    //        _WKWebExtensionTabChangedPropertiesLoading
    //        _WKWebExtensionTabChangedPropertiesTitle
    //        _WKWebExtensionTabChangedPropertiesURL
    func didChangeTabProperties(_ properties: _WKWebExtensionTabChangedProperties, for tab:_WKWebExtensionTab)

}

// Manages web extensions and web extension context
@available(macOS 13.1, *)
final class WebExtensionManager: NSObject, WebExtensionManaging {

    static let shared = WebExtensionManager()

    static private func loadWebExtension(path: String) -> _WKWebExtension? {
        let extensionURL = URL(fileURLWithPath: path)
        let webExtension = try? _WKWebExtension(resourceBaseURL: extensionURL)
        return webExtension
    }

    // swiftlint:disable force_try
    static private func makeContext(for webExtension: _WKWebExtension) -> _WKWebExtensionContext {
        let context = _WKWebExtensionContext(for: webExtension)
        context.uniqueIdentifier = UUID().uuidString
        let matchPattern = try! _WKWebExtension.MatchPattern(string: "*://*/*")
        context.setPermissionStatus(.grantedExplicitly, for: matchPattern, expirationDate: nil)
        return context
    }
    // swiftlint:disable force_try

    lazy var extensions: [_WKWebExtension] = {
        let emoji = WebExtensionManager.loadWebExtension(path: Bundle.main.path(forResource: "emoji-substitution", ofType: nil)!)
        let nightEye = WebExtensionManager.loadWebExtension(path: "/Applications/Night Eye.app/Contents/PlugIns/Night Eye Extension.appex/Contents/Resources/")
        let picker = WebExtensionManager.loadWebExtension(path: Bundle.main.path(forResource: "cookie-bg-picker", ofType: nil)!)
        let bitwarden = WebExtensionManager.loadWebExtension(path: "/Applications/Bitwarden.app/Contents/PlugIns/safari.appex/Contents/Resources/")
        let lastpass = WebExtensionManager.loadWebExtension(path: "/Applications/LastPass.app/Contents/PlugIns/safariext.appex/Contents/Resources/")
        let languageTool = WebExtensionManager.loadWebExtension(path: "/Applications/LanguageTool.app/Contents/PlugIns/LanguageTool.appex/Contents/Resources/")
        return [emoji!, bitwarden!]
    }()

    // Context manages the extension's permissions and allows it to inject content, run background logic, show popovers, and display other web-based UI to the user.
    lazy var contexts: [_WKWebExtensionContext] = {
        return extensions.map {
            WebExtensionManager.makeContext(for: $0)
        }
    }()

    lazy var extensionController = {
        let controller = _WKWebExtensionController()

        contexts.forEach {
            do {
                try controller.loadExtensionContext($0)
            } catch {
                fatalError("Didn't load extension")
            }
        }

        controller.delegate = self
        return controller
    }()

    func setUpWebExtensionController(for configuration: WKWebViewConfiguration) {
        configuration._setWebExtensionController(extensionController)
    }

    // MARK: - Context

    func didOpenWindow(_ window: _WKWebExtensionWindow) {
        extensionController.didOpen(window)
    }

    func didCloseWindow(_ window: _WKWebExtensionWindow) {
        extensionController.didClose(window)
    }

    func didFocusWindow(_ window: _WKWebExtensionWindow) {
        extensionController.didFocus(window)
    }

    func didOpenTab(_ tab: _WKWebExtensionTab) {
        extensionController.didOpen(tab)
    }

    func didCloseTab(_ tab: _WKWebExtensionTab, windowIsClosing: Bool) {
        extensionController.didClose(tab, windowIsClosing: windowIsClosing)
    }

    func didActivateTab(_ tab: _WKWebExtensionTab, previousActiveTab: _WKWebExtensionTab?) {
        extensionController.didActivate(tab, previousActiveTab: previousActiveTab)
    }

    // swiftlint:disable force_cast
    func didSelectTabs(_ tabs: [_WKWebExtensionTab]) {
//        extensionController.didSelect(NSSet(array: tabs))
    }

    func didDeselectTabs(_ tabs: [_WKWebExtensionTab]) {
//        extensionController.didDeselect(NSSet(array: tabs))
    }
    // swiftlint:enable force_cast

    func didMoveTab(_ tab: _WKWebExtensionTab, from oldIndex: Int, in oldWindow: _WKWebExtensionWindow) {
        extensionController.didMoveTab(tab, from: oldIndex, in: oldWindow)
    }

    func didReplaceTab(_ oldTab: _WKWebExtensionTab, with tab: _WKWebExtensionTab) {
        extensionController.didReplaceTab(oldTab, with: tab)
    }

    func didChangeTabProperties(_ properties: _WKWebExtensionTabChangedProperties, for tab: _WKWebExtensionTab) {
        extensionController.didChangeTabProperties(properties, for: tab)
    }

}

@available(macOS 13.1, *)
extension WebExtensionManager: _WKWebExtensionControllerDelegate {

    func webExtensionController(_ controller: _WKWebExtensionController, openWindowsFor extensionContext: _WKWebExtensionContext) -> [_WKWebExtensionWindow] {
        os_log(.error, log: .extensions, "Open window for")
        return []
    }

    func webExtensionController(_ controller: _WKWebExtensionController, focusedWindowFor extensionContext: _WKWebExtensionContext) -> _WKWebExtensionWindow? {
        os_log(.error, log: .extensions, "Focused window for")
        return nil
    }

    func webExtensionController(_ controller: _WKWebExtensionController, openNewWindowWith options: _WKWebExtensionWindowCreationOptions, for extensionContext: _WKWebExtensionContext) async throws -> _WKWebExtensionWindow? {
        os_log(.error, log: .extensions, "Open new window with")
        return nil
    }

    func webExtensionController(_ controller: _WKWebExtensionController, openOptionsPageFor extensionContext: _WKWebExtensionContext) async throws {
        os_log(.error, log: .extensions, "Open options page for")
    }

    func webExtensionController(_ controller: _WKWebExtensionController, promptForPermissions permissions: Set<_WKWebExtension.Permission>, in tab: _WKWebExtensionTab?, for extensionContext: _WKWebExtensionContext) async -> Set<_WKWebExtension.Permission> {
        os_log(.error, log: .extensions, "Open options page for")
        return Set()
    }

    func webExtensionController(_ controller: _WKWebExtensionController, promptForPermissionMatchPatterns matchPatterns: Set<_WKWebExtension.MatchPattern>, in tab: _WKWebExtensionTab?, for extensionContext: _WKWebExtensionContext) async -> Set<_WKWebExtension.MatchPattern> {
        os_log(.error, log: .extensions, "Prompt for permission match patterns")
        return Set()
    }

    func webExtensionController(_ controller: _WKWebExtensionController, promptForPermissionToAccess urls: Set<URL>, in tab: _WKWebExtensionTab?, for extensionContext: _WKWebExtensionContext) async -> Set<URL> {
        os_log(.error, log: .extensions, "Prompt for permission match patterns")
        return Set()
    }

    func webExtensionController(_ controller: _WKWebExtensionController, sendMessage message: Any, to applicationIdentifier: String?, for extensionContext: _WKWebExtensionContext) async throws -> Any? {
        return message
    }

    func webExtensionController(_ controller: _WKWebExtensionController, connectUsingMessagePort port: _WKWebExtension.MessagePort, for extensionContext: _WKWebExtensionContext) async throws {

    }

    func webExtensionController(_ controller: _WKWebExtensionController, presentPopupFor action: _WKWebExtension.Action, for context: _WKWebExtensionContext) async throws {

    }

}
