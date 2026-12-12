//
//  SR66UIDeviceUtilities.swift
//  skyRoute66 Utilities for UIDevice
//

///  MIT License
///
///  Copyright (c) 2026 Harrison Kong / skyRoute66
///
///  Permission is hereby granted, free of charge, to any person obtaining a copy
///  of this software and associated documentation files (the "Software"), to deal
///  in the Software without restriction, including without limitation the rights
///  to use, copy, modify, merge, publish, distribute, sublicense, and/or sell/
///  copies of the Software, and to permit persons to whom the Software is
///  furnished to do so, subject to the following conditions:
///
///  The above copyright notice and this permission notice shall be included in all
///  copies or substantial portions of the Software.
///
///  THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
///  IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
///  FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
///  AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
///  LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
///  OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
///  SOFTWARE.

//  Version: 1.2.0
//
//  Version History
//  -----------------------------------------------------------------
//  1.0.0     - 2026/11/20 initial release
//  1.1.0     - 2026/12/07 Add window-based size and orientation utilities
//  2.0.0     - 2026/12/11 Migrated to window-based functions

import UIKit

// Note: It is advised that you call these methods after a slight delay
// when responding to the UIDevice.orientationDidChangeNotification
// notification so that the width and height have a chance to update
//
// Example:
//
//   DispatchQueue.main.asyncAfter(deadline: .now() + 0.35) {
//
//       let screenWidth = sr66ScreenWidth()
//       let screenHeight = sr66ScreenHeight()
//       // other code
//   }

@MainActor
private func sr66ActiveWindow() -> UIWindow? {
    return UIApplication.shared.connectedScenes
        .compactMap { $0 as? UIWindowScene }
        .filter { $0.activationState == .foregroundActive }
        .flatMap { $0.windows }
        .first { $0.isKeyWindow }
}

@MainActor
public func sr66IsWindowLandscape(_ window: UIWindow? = nil) -> Bool {
    guard let window = window ?? sr66ActiveWindow() else { return false }
    return window.bounds.width > window.bounds.height
}

@MainActor
public func sr66IsWindowPortrait(_ window: UIWindow? = nil) -> Bool {
    guard let window = window ?? sr66ActiveWindow() else { return false }
    return window.bounds.height > window.bounds.width
}

@MainActor
public func sr66WindowHeight(_ window: UIWindow? = nil) -> CGFloat {
    return (window ?? sr66ActiveWindow())?.bounds.height ?? 0.0
}

@MainActor
public func sr66WindowLongerEdge(_ window: UIWindow? = nil) -> CGFloat {
    guard let window = window ?? sr66ActiveWindow() else { return 0.0 }
    let w = window.bounds.width
    let h = window.bounds.height
    return max(w, h)
}

@MainActor
public func sr66WindowSize(_ window: UIWindow? = nil) -> CGSize {
    return (window ?? sr66ActiveWindow())?.bounds.size ?? .zero
}

@MainActor
public func sr66WindowShorterEdge(_ window: UIWindow? = nil) -> CGFloat {
    guard let window = window ?? sr66ActiveWindow() else { return 0.0 }
    let w = window.bounds.width
    let h = window.bounds.height
    return min(w, h)
}

@MainActor
public func sr66WindowWidth(_ window: UIWindow? = nil) -> CGFloat {
    return (window ?? sr66ActiveWindow())?.bounds.width ?? 0.0
}
