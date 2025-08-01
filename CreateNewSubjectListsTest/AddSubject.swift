//
//  AddSubject.swift
//  CreateNewSubjectListsTest
//
//  Created by Scholar on 7/30/25.
//

import Foundation
import SwiftUI
import SwiftData

func addSubject(name: String, color: Color) {
    guard let context = modelContext else { return }
    
    let newSubject = Subject(name: name, color: color)
    context.insert(newSubject)
    
    do {
        try context.save()
    } catch {
        print("Failed to save subject: \(error)")
    }
}

func deleteSubject(_ subject: Subject) {
    guard let context = modelContext else { return }
    
    context.delete(subject)
    
    do {
        try context.save()
    } catch {
        print("Failed to delete subject: \(error)")
    }
}
