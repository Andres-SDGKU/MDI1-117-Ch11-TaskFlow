//
//  MockNotificationScheduler.swift
//  TaskFlow
//
//  Created by Andres de la Cruz on 12/12/26.
//

import Foundation
@testable import TaskFlow

class MockNotificationScheduler: NotificationSchedulingProtocol {
    var scheduleCallCount = 0
    var lastScheduleTask: TaskItem?
    
    func scheduleReminder(for task: TaskItem) {
        scheduleCallCount += 1
        lastScheduleTask = task
    }
}
