//
//  ProductsViewModel.swift
//  Productos
//
//  Created by Aldo Castro on 11.11.25.
//

import SwiftUI
import Combine

@Observable
final class CatalogViewModel {
    var showFavoritesOnly: Bool = false
    var selectedCategory: ProductCategory? = nil
    var products: [Product] {
        var filteredProducts = _products
        
        if showFavoritesOnly {
            filteredProducts = filteredProducts.filter { isFavorite(id: $0.id) }
        }
        
        if let selectedCategory {
            filteredProducts = filteredProducts.filter { $0.category == selectedCategory }
        }
        
        return filteredProducts
    }

    private var _products: [Product]
    private var favorites: Set<Int> = []
    private let repository: any Repository
    
    init(repository: any Repository = CatalogRepository()) {
        self.repository = repository
        do {
            self._products = try repository.load().products
        } catch {
            print(error)
            self._products = [Product.sample]
        }
    }
    
    func isFavorite(id: Int) -> Bool {
        favorites.contains(id)
    }
    
    func toggleFavorite(id: Int) {
        if !favorites.isEmpty && favorites.contains(id) {
            favorites.remove(id)
        } else {
            favorites.insert(id)
        }
    }
}


extension ProductCategory {
    var displayName: String {
        let raw = self.rawValue
        let words = raw.split(separator: "-")
        return words
            .map { $0.capitalized }
            .joined(separator: " ")
    }
}
