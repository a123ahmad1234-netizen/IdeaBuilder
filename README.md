# IdeaBuilder

A small Pomodoro-style focus timer for iOS. The app uses a UIKit shell that hosts a SwiftUI view via `UIHostingController`.

## Features
- Adjustable focus duration (5-90 min in 5-min steps) via a `Stepper`
- Start / Pause / Reset controls
- Plays a bundled `alarm.mp3` sound when a session ends
- Posts a local `UNUserNotification` ("Time's up! / Pomodoro session complete") on completion
- Daily Pomodoro counter persisted in `UserDefaults`, auto-resets each new day

This is a small SwiftUI + UIKit hosting learning project.

## Tech
SwiftUI - UIKit (`UIHostingController`) - AVFoundation - UserNotifications - iOS

## Run
Open `IdeaBuilder.xcodeproj` in Xcode and run on the iOS simulator.
