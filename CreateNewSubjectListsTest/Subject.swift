//
//  Subject.swift
//  CreateNewSubjectListsTest
//
//  Created by Scholar on 7/30/25.
//

import Foundation
import SwiftUI
import SwiftData

@Model
class Subject {
    var id = UUID()
    var name: String
    var colorHex: String
    @Relationship(deleteRule: .cascade) var tasks: [Task] = []
    
    var color: Color {
        get { Color(hex: colorHex) }
        set { colorHex = newValue.toHex() }
    }//color
    
    init(name: String, color: Color) {
        self.name = name
        self.colorHex = color.toHex()
    }//init
}//class

