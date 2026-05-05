# DashboardProject

Reactive Financial Dashboard built with SwiftUI, Combine, MVVM-C, and Swinject.

## Overview

The app shows a simulated BPD financial dashboard with product balances that refresh every 5 seconds. Users can select a product from the dashboard and navigate to its detail screen.

## Architecture

- `App`: app entry point, dependency container, and coordinators.
- `Domain`: models, repository contract, and use case.
- `Data`: simulated financial repository.
- `Presentation`: SwiftUI views and dashboard ViewModel.
- `Core`: small formatting helpers.

## Dependencies

- SwiftUI
- Combine
- Swinject
- XCTest

## Tests

Run unit tests from Xcode or with:

```sh
xcodebuild test -project "DashboardProject.xcodeproj" -scheme "DashboardProject" -destination "platform=iOS Simulator,name=iPhone 17,OS=26.3.1" -only-testing:DashboardProjectTests
```
