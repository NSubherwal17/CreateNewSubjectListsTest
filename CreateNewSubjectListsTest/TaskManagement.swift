//
//  TaskManagement.swift
//  CreateNewSubjectListsTest
//
//  Created by Scholar on 7/30/25.
//

import Foundation
import SwiftUI
import SwiftData

func addTask(to subject: Subject, name: String, dueDate: Date, notes: String = "") {
    guard let context = modelContext else { return }
    
    let newTask = Task(name: name, dueDate: dueDate, notes: notes, subject: subject)
    subject.tasks.append(newTask)
    context.insert(newTask)
    
    do {
        try context.save()
    } catch {
        print("Failed to save task: \(error)")
    }
}

func toggleTaskCompletion(_ task: Task) {
    guard let context = modelContext else { return }
    
    task.isCompleted.toggle()
    
    do {
        try context.save()
    } catch {
        print("Failed to update task: \(error)")
    }
}

func deleteTask(_ task: Task) {
    guard let context = modelContext else { return }
    
    context.delete(task)
    
    do {
        try context.save()
    } catch {
        print("Failed to delete task: \(error)")
    }
}
