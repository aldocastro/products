//
//  ContentView.swift
//  Productos
//
//  Created by Aldo Castro on 10.11.25.
//

import SwiftUI

struct ProductList: View {
    @Environment(CatalogViewModel.self) var vm
    @State private var title: String = "Productos"
    
    var body: some View {
        NavigationStack {
            List(vm.products) { product in
                let isFavorite = vm.isFavorite(id: product.id)
                NavigationLink(value: product) {
                    ProductRow(product: product, isFavorite: isFavorite)
                }
                .swipeActions(edge: .trailing, allowsFullSwipe: true) {
                    Button {
                        vm.toggleFavorite(id: product.id)
                    } label: {
                        Label(isFavorite ? "No me gusta" : "Me gusta", systemImage: isFavorite ? "heart.slash.fill" : "heart.fill")
                    }
                }
            }
            .toolbar {
                ToolbarItem {
                    Menu {
                        Button("All") {
                            vm.selectedCategory = nil
                            title = "Productos"
                        }
                        ForEach(ProductCategory.allCases, id: \.hashValue) { category in
                            Button(category.displayName) {
                                vm.selectedCategory = category
                                title = category.displayName
                            }
                        }
                    } label: {
                        Label("Categorias",  systemImage: "line.3.horizontal.decrease")
                    }
                    .menuStyle(.borderlessButton)
                }
                ToolbarItem {
                    let imageName = vm.showFavoritesOnly ? "heart.fill" : "heart"
                    Button("Favoritos", systemImage: imageName) {
                        vm.showFavoritesOnly.toggle()
                    }
                }
            }
            .navigationDestination(for: Product.self) {
                ProductDetail(vm: vm, product: $0)
            }
            .navigationTitle(title)
        }
    }
}

#Preview {
    ProductList()
        .environment(CatalogViewModel(repository: CatalogRepositoryTest()))
}
