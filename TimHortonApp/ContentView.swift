//
//  ContentView.swift
//  TimHortonApp
//
//  Created by Syed Fahad Rasheed on 2026-05-22.
//

import SwiftUI

struct ContentView: View {
    // shareing order store connected to the app
    @StateObject var store = OrderStore()
    
    
    
    var body: some View {
        NavigationView{
           
            List {
                
                // loops for every order
                ForEach(store.orders) { order in
                    VStack(alignment: .leading){
                        Text(order.name)
                            .font(.headline)
                        Text("\(order.size) and \(order.drink)")
                        
                        if !order.notes.isEmpty {
                            Text(order.notes)
                                .font(.caption)
                            
              }
            }
         }
       }
            .navigationTitle("Coffee on the Run")
            // toolbar used for navigation buttons
                .toolbar {
                    
                    // button to open and add order screen
                    ToolbarItem(placement: .navigationBarTrailing){
                        
                        NavigationLink(destination: AddOrderView(store:store)){
                            Text("Add  an Order")
            }
        }
      }
    }
  }
}

     

#Preview {
    ContentView()
}
