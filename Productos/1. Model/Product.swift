//
//  Product.swift
//  Productos
//
//  Created by Aldo Castro on 11.11.25.
//

import Foundation

struct Product: Identifiable, Hashable, Codable {
    let id: Int
    let title: String
    let description: String
    let category: ProductCategory
    let price: Double
    let images: [String]
    let thumbnail: String
}

extension Product {
    static var sample: Product {
        Product(
            id: 1,
            title: "Essence Mascara Lash Princess",
            description:
                "The Essence Mascara Lash Princess is a popular mascara known for its volumizing and lengthening effects. Achieve dramatic lashes with this long-lasting and cruelty-free formula.",
            category: .beauty,
            price: 9.99,
            images: ["https://cdn.dummyjson.com/product-images/beauty/essence-mascara-lash-princess/1.webp"],
            thumbnail: "https://cdn.dummyjson.com/product-images/beauty/essence-mascara-lash-princess/thumbnail.webp"
        )
    }
}
