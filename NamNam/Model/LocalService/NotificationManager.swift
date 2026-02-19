//
//  NotificationManager.swift
//  NamNam
//
//  Created by Noha Ali Gomaa on 19/02/2026.
//

import UserNotifications

class NotificationManager {
    static let shared = NotificationManager()

    // Ask for permission
    func requestPermission() {
        UNUserNotificationCenter.current().requestAuthorization(
            options: [.alert, .sound, .badge]
        ) { granted, error in
            if granted {
                print("Permission granted")
            }
        }
    }

    // Schedule notification for a meal
    func scheduleMealNotification(meal: Meal, date: Date) {
        let content = UNMutableNotificationContent()
        content.title = "🍽️ Meal Reminder"
        content.body = "\(meal.strMeal) is on your menu today!"
        content.sound = .default

        // Set trigger to fire at the selected date
        var components = Calendar.current.dateComponents(
            [.year, .month, .day, .hour, .minute],
            from: date
        )
        components.hour = 23  // notify at 9AM on that day
        components.minute = 15

        let trigger = UNCalendarNotificationTrigger(
            dateMatching: components,
            repeats: false
        )

        let request = UNNotificationRequest(
            identifier: meal.idMeal, // use meal id so we can cancel it later
            content: content,
            trigger: trigger
        )

        UNUserNotificationCenter.current().add(request) { error in
            if let error {
                print("Notification error: \(error)")
            }
        }
    }

    // Cancel notification for a meal
    func cancelNotification(mealId: String) {
        UNUserNotificationCenter.current().removePendingNotificationRequests(
            withIdentifiers: [mealId]
        )
    }
}
