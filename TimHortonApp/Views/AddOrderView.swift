//
//  AddOrderView.swift
//  TimHortonApp
//
//  Created by Syed Fahad Rasheed on 2026-05-22.
//

import SwiftUI

struct AddOrderView : View {
    
// Sharing order store from main screen
    @ObservedObject var store: OrderStore
    
    //// storing all the user inputs
    @State private var name = ""
    @State private var drink = ""
    @State private var size = "Medium"
    @State private var notes = ""
    
    let sizes = ["Small", "Medium", "Large"]
    
    var body: some View {
        Form{
            TextField("Please enter your name", text: $name)
                .textFieldStyle(RoundedBorderTextFieldStyle())
            
            
            TextField("Please enter the drink you would like", text: $drink)
                .textFieldStyle(RoundedBorderTextFieldStyle())
            
            // picker used to select drink size
            Picker("Size", selection: $size){
                ForEach(sizes, id: \.self) { size in
                    Text(size)
                    
                }
            }
            
            
            TextField("how would you like your drink", text: $notes)
                .textFieldStyle(RoundedBorderTextFieldStyle())
        // Adding a button to save order
            Button("Save order"){
                let newOrder = Order(
                    name: name,
                    drink: drink,
                    size: size,
                    notes: notes )
                store.addOrder(newOrder)
                name = ""
                drink = ""
                size = "Medium"
                notes = ""
            }
            
        }
        .navigationTitle("Add Order")
       
    }

    
}
#Preview {

    AddOrderView(store: OrderStore())

}
