//
//  NotificationSchedulingProtocol.swift
//  TaskFlow
//
//  Created by Andres de la Cruz on 12/12/26.
//

import Foundation

protocol NotificationSchedulingProtocol {
    func scheduleReminder(for task: TaskItem)
}

class NotificationScheduler: NotificationSchedulingProtocol {
    func scheduleReminder(for task: TaskItem) {
        // The real User notification goes here
    }
}
