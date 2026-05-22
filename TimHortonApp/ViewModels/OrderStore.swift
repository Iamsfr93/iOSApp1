//
//  OrderStore.swift
//  TimHortonApp
//
//  Created by Syed Fahad Rasheed on 2026-05-22.
//

import SwiftUI
import Foundation
import Combine
// Sharing store used to manage all coffee orders
class OrderStore : ObservableObject {
    
    // stores all orders added in the app
    @Published var orders: [Order] = []
    
    func addOrder(_ order: Order) {
        orders.append(order)
    }
    
    
}
