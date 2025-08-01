//
//  CalendarViewMethods.swift
//  CreateNewSubjectListsTest
//
//  Created by Scholar on 7/30/25.
//

import Foundation
import SwiftUI
import SwiftData

func tasksForDate(_ date: Date, from subjects: [Subject]) -> [(task: Task, subject: Subject)] {
    var tasksForDate: [(task: Task, subject: Subject)] = []
    
    for subject in subjects {
        let tasksOnDate = subject.tasks.filter { task in
            Calendar.current.isDate(task.dueDate, inSameDayAs: date)
        }
        
        for task in tasksOnDate {
            tasksForDate.append((task: task, subject: subject))
        }
    }
    
    // Sort by due time
    return tasksForDate.sorted { $0.task.dueDate < $1.task.dueDate }
}

func hasTasksOnDate(_ date: Date, from subjects: [Subject]) -> Bool {
    return subjects.contains { subject in
        subject.tasks.contains { task in
            Calendar.current.isDate(task.dueDate, inSameDayAs: date)
        }
    }
}
