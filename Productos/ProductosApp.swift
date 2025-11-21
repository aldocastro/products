//
//  ProductosApp.swift
//  Productos
//
//  Created by Aldo Castro on 10.11.25.
//

import SwiftUI

@main
struct ProductosApp: App {
    @State private var vm = CatalogViewModel()
    var body: some Scene {
        WindowGroup {
            MainTabView()
                .environment(vm)
        }
    }
}
