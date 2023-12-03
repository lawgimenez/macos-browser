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
final class WebExtensionManager: WebExtensionManaging {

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
        let emoji = WebExtensionManager.loadWebExtension(path: Bundle.main.path(forResource: "emoji-substitution", ofType: nil)!)!
        let nightEye = WebExtensionManager.loadWebExtension(path: "/Applications/Night Eye.app/Contents/PlugIns/Night Eye Extension.appex/Contents/Resources/")!
//        let picker = WebExtensionManager.loadWebExtension(path: Bundle.main.path(forResource: "cookie-bg-picker", ofType: nil)!)!
        return [emoji, nightEye]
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

        //TODO setup delegate
        return controller
    }()

    func setUpWebExtensionController(for configuration: WKWebViewConfiguration) {
        configuration._setWebExtensionController(extensionController)
    }

    // MARK: - Context

    func didOpenWindow(_ window: _WKWebExtensionWindow) {
        contexts.forEach { $0.didOpen(window) }
    }

    func didCloseWindow(_ window: _WKWebExtensionWindow) {
        contexts.forEach { $0.didClose(window) }
    }

    func didFocusWindow(_ window: _WKWebExtensionWindow) {
        contexts.forEach { $0.didFocus(window) }
    }

    func didOpenTab(_ tab: _WKWebExtensionTab) {
        contexts.forEach { $0.didOpen(tab) }
    }

    func didCloseTab(_ tab: _WKWebExtensionTab, windowIsClosing: Bool) {
        contexts.forEach { $0.didClose(tab, windowIsClosing: windowIsClosing) }
    }

    func didActivateTab(_ tab: _WKWebExtensionTab, previousActiveTab: _WKWebExtensionTab?) {
        contexts.forEach { $0.didActivate(tab, previousActiveTab: previousActiveTab) }
    }

    // swiftlint:disable force_cast
    func didSelectTabs(_ tabs: [_WKWebExtensionTab]) {
        contexts.forEach { $0.didSelect(NSSet(array: tabs) as! Set<AnyHashable>) }
    }

    func didDeselectTabs(_ tabs: [_WKWebExtensionTab]) {
        contexts.forEach { $0.didDeselect(NSSet(array: tabs) as! Set<AnyHashable>) }
    }
    // swiftlint:enable force_cast

    func didMoveTab(_ tab: _WKWebExtensionTab, from oldIndex: Int, in oldWindow: _WKWebExtensionWindow) {
        // not necessary yet
    }

    func didReplaceTab(_ oldTab: _WKWebExtensionTab, with tab: _WKWebExtensionTab) {
        // not necessary yet
    }

    func didChangeTabProperties(_ properties: _WKWebExtensionTabChangedProperties, for tab: _WKWebExtensionTab) {
        contexts.forEach { $0.didChangeTabProperties(properties, for: tab) }
    }

}
