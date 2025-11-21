//
//  FavoritesList.swift
//  Productos
//
//  Created by Aldo Castro on 20.11.25.
//

import SwiftUI

struct FavoritesList: View {
    @Environment(CatalogViewModel.self) var vm
    
    var body: some View {
        NavigationStack {
            List(vm.products.filter { vm.isFavorite(id: $0.id) }) { product in
                NavigationLink(value: product) {
                    ProductRow(product: product, isFavorite: true)
                }
            }
            .navigationTitle("Favoritos")
            .navigationDestination(for: Product.self) {
                ProductDetail(vm: vm, product: $0)
            }
        }
    }
}

#Preview {
    FavoritesList()
        .environment(CatalogViewModel(repository: CatalogRepositoryTest()))
}
