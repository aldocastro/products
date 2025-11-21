//
//  MainTabView.swift
//  Productos
//
//  Created by Aldo Castro on 20.11.25.
//

import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView {
            Tab("Home", systemImage: "house") {
                ProductList()
            }
            Tab("Favoritos", systemImage: "star") {
                FavoritesList()
            }
            Tab("Compras", systemImage: "cart") {
                CartView()
            }
        }
    }
}

#Preview {
    MainTabView()
}
