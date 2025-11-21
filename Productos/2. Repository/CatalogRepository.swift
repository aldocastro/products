//
//  CatalogRepository.swift
//  Productos
//
//  Created by Aldo Castro on 11.11.25.
//

import Foundation

protocol Repository: JSONParser {
    associatedtype T = Catalog
    
    func load() throws -> Catalog
    func save(_ catalog: Catalog) throws
}

struct CatalogRepository: Repository {
    let filename: String = "products_100"
}

struct CatalogRepositoryTest: Repository {
    let filename: String = "products_tests"
    
    func save(_ catalog: Catalog) throws {
        print("hola vamos a guardar el catalogo: \(catalog)")
    }
}
