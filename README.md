# <img src="./docs/logo256.jpg" width="40" height="40" alt="skyRoute66 logo" style="vertical-align:middle"> SR66UIDeviceUtilities

#### A lightweight collection of Swift utility functions for UIKit that simplifies device detection and device-specific interface adaptation in iOS applications.

![Swift](https://img.shields.io/static/v1?label=Swift&message=6.0%20or%20above&color=%23FF4400&style=plastic)
![iOS](https://img.shields.io/static/v1?label=iOS&message=13.0%20or%20above&color=yellow&style=plastic)
![License](https://img.shields.io/static/v1?label=license&message=MIT&color=green&style=plastic)
![Category](https://img.shields.io/static/v1?label=category&message=User%20Interface&color=blue&style=plastic)

---

## VERSION HISTORY

| Version | Date | Description | Author |
| :--- | :--- | :--- | :--- |
| v1.0.0 | 2026-11-20 | Initial Swift Package Manager release | @harrisonkong |
| v1.1.0 | 2026-12-07 | Add window-based size and orientation utilities | @harrisonkong |
| v2.0.0 | 2026-12-11 | Migrated to window-based functions | @harrisonkong |

## MINIMUM REQUIREMENTS

**Swift** 6.0 or above

**iOS** 13.0 or above

## DEPENDENCIES

**None**

## WHAT IS IT?

This package provides methods that return information about UIDevice. This is a required package for many other **skyRoute66** UI components.

## INSTALLATION

### Swift Package Manager

In Xcode, select:

**File → Add Package Dependencies...**

Enter the Git repository URL:

```url
https://github.com/harrisonkong/SR66UIDeviceUtilities
```

Add the `SR66UIDeviceUtilities` package product to your application target.

Import the package in source files that use it:

```swift
import SR66UIDeviceUtilities
```

## HOW TO USE IT

Note:

1. It is advised that you call these methods after a slight delay when responding to the `UIDevice.orientationDidChangeNotification` notification so that the width and height have a chance to update.
2. All methods are annotated with `@MainActor` and must be called from the **main actor**.

	Example:
	
	```swift
	DispatchQueue.main.asyncAfter(deadline: .now() + 0.35) {
	
	    let screenWidth = sr66WindowWidth()
	    let screenHeight = sr66WindowHeight()
	    // other code
	}
	```

3. **For All Functions**

	If no window is specified, the first key window of a foreground-active window scene is used. If no such window exists, window selection returns `nil`. For multi-window applications, explicitly specify	the desired window.

	```swift
	public func sr66IsWindowLandscape() -> Bool
	```
	
	- Return if active window's width > height
	- Return false if the active window cannot be determined
	
	```swift
	public func sr66IsWindowPortrait() -> Bool
	```
	
	- Return if active window's height > width
 	- Return false if the active window cannot be determined

	```swift
	public func sr66WindowHeight(_ window: UIWindow? = nil) -> CGFloat
	```
	
	- Return the active window's height
	- Return 0.0 if the active window cannot be determined

	```swift
	public func sr66WindowWidth() -> CGFloat
	```
	
	- Return the active window's width
	- Return 0.0 if the active window cannot be determined

	```swift
	public func sr66ScreenLongerEdge() -> CGFloat
	```
	
	- Returns the longer of the active window's width and height
	- Return 0.0 if the active window cannot be determined
	
	```swift
	public func sr66ScreenShorterEdge() -> CGFloat
	```
	
	- Returns the shorter of the active window's width and height
	- Return 0.0 if the active window cannot be determined
	
	```swift
	public func sr66ScreenSize() -> CGSize
	```
	
	- Return a CGSize of the active window
	- Return `.zero` if the active window cannot be determined

## KNOWN ISSUES

There are no known issues currently.

## LICENSE

`SR66UIDeviceUtilities` is available under the [MIT License](LICENSE).
