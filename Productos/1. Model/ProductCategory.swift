//
//  ProductCategory.swift
//  Productos
//
//  Created by Aldo Castro on 11.11.25.
//

import Foundation

enum ProductCategory: String, CaseIterable, Codable {
    case beauty, fragrances, furniture, groceries, laptops
    case homeDecoration = "home-decoration"
    case kitchenAccessories = "kitchen-accessories"
    case mensShirts = "mens-shirts"
    case mensShoes = "mens-shoes"
    case mensWatches = "mens-watches"
    case mobileAccessories = "mobile-accessories"
}
