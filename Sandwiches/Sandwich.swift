//
//  Sandwich.swift
//  Sandwiches
//
//  Created by Carmine on 8/15/25.
//

import Foundation

struct Sandwich: Identifiable{
    var id = UUID()
    var name: String
    var ingredientCount: Int
    var isSpicy: Bool = false
    
    var imageName: String {return name}
    var thumbnailName: String {return name + "-Thumbnail"}
}

let testData = [
    Sandwich(name: "California Quinoa Burger", ingredientCount: 4, isSpicy: false),
    Sandwich(name: "Caprese", ingredientCount: 4, isSpicy: false),
    Sandwich(name: "Double Wrap Bean Tacos", ingredientCount: 3, isSpicy: false),
    Sandwich(name: "Egg & Ham Openface", ingredientCount: 5, isSpicy: true),
    Sandwich(name: "Green Goddess Pita", ingredientCount: 2, isSpicy: false),
    Sandwich(name: "Grilled White Cheese", ingredientCount: 4, isSpicy: false),
    Sandwich(name: "Northern Soul Grilled Cheese", ingredientCount: 2, isSpicy: true),
    Sandwich(name: "Patty Melt", ingredientCount: 2, isSpicy: false),
    Sandwich(name: "Toasted Ham and Cheese", ingredientCount: 3, isSpicy: true),
    Sandwich(name: "Triple Meat & Cheese", ingredientCount: 4, isSpicy: false),
    Sandwich(name: "Vegan Blackbean Burger", ingredientCount: 4, isSpicy: true),
    
]
