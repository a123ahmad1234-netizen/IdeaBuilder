
import Foundation
import SwiftUI
import AVFoundation
import UserNotifications


class PomodoroManager: ObservableObject {
    @Published var isRunning = false
    @Published var remainingSeconds = 25 * 60
    @Published var focusMinutes = 25
    private var timer: Timer?

    func start() {
        isRunning = true
        timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { _ in
            if self.remainingSeconds > 0 {
                self.remainingSeconds -= 1
            } else {
                self.stop()
            }
        }
    }

    func stop() {
        timer?.invalidate()
        timer = nil
        isRunning = false
        playSound()
        sendNotification()
        increaseCount()
    }

    func reset() {
        stop()
        remainingSeconds = focusMinutes * 60
    }

    // 🔔 Sound + Notifications + Daily Count

    func playSound() {
        guard let url = Bundle.main.url(forResource: "alarm", withExtension: "mp3") else { return }
        var player: AVAudioPlayer?
        player = try? AVAudioPlayer(contentsOf: url)
        player?.play()
    }

    func sendNotification() {
        let content = UNMutableNotificationContent()
        content.title = "Time’s up!"
        content.body = "Pomodoro session complete 🎉"
        content.sound = .default
        let request = UNNotificationRequest(identifier: UUID().uuidString,
                                            content: content,
                                            trigger: nil)
        UNUserNotificationCenter.current().add(request)
    }

    @Published var dailyCount = UserDefaults.standard.integer(forKey: "dailyCount")
    @Published var lastDate = UserDefaults.standard.object(forKey: "lastDate") as? Date ?? Date()

    func increaseCount() {
        let calendar = Calendar.current
        if !calendar.isDateInToday(lastDate) {
            dailyCount = 0
            lastDate = Date()
        }
        dailyCount += 1
        UserDefaults.standard.set(dailyCount, forKey: "dailyCount")
        UserDefaults.standard.set(lastDate, forKey: "lastDate")
    }
}
