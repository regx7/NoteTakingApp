//
//  Note.swift
//  NoteTakingApp
//
//  Created by Regie Lopez on 2/13/26.
//

import Foundation

struct Note: Identifiable, Codable {
    var id = UUID()
    var title: String
    var content: String
    var isCompleted: Bool = false
}
