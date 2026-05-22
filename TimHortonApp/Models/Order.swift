//
//  Order.swift
//  TimHortonApp
//
//  Created by Syed Fahad Rasheed on 2026-05-22.
//

import Foundation

    // declaring attributes of orders
// Identifiable is used as we are going to provide unique id
// codabale is used for loading and storing the data

// Model used to store one coffee order
struct Order : Identifiable, Codable {
    // unique id for every order
    var id = UUID()
    var name : String
    var drink : String
    var size : String
    // extra instructions for the drink
    var notes: String

    
}
