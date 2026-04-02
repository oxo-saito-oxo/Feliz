//
//  EarnedReward.swift
//  Feliz
//
//  Created by saito manaka on 2026/04/01.
//

import Foundation
import SwiftData

@Model
class EarnedReward {
    var id: UUID = UUID()
    var title: String
    var date: Date
    var cost: Int
    
    @Attribute(.externalStorage) var imageData: Data?
    
    init(title: String, date: Date = Date(), cost: Int, imageData:  Data? = nil) {
        self.title = title
        self.date = date
        self.cost = cost
        self.imageData = imageData
    }
}
