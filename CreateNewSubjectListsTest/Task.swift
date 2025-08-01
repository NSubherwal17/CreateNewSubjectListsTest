//
//  Task.swift
//  CreateNewSubjectListsTest
//
//  Created by Scholar on 7/30/25.
//

import Foundation
import SwiftUI
import SwiftData

@Model
class Task {
    var id = UUID()
    var name: String
    var dueDate: Date
    var isCompleted: Bool = false
    var notes: String = ""
    var subject: Subject?
    
    var dueDateSection: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        return formatter.string(from: dueDate)
    }//var
    
    init(name: String, dueDate: Date, notes: String = "", subject: Subject? = nil) {
        self.name = name
        self.dueDate = dueDate
        self.notes = notes
        self.subject = subject
    }//init
}//class
