//
//  JSONParserError.swift
//  Productos
//
//  Created by Aldo Castro on 11.11.25.
//

import Foundation

enum JSONParserError: Error {
    case fileNotFound(String)
    case dataLoadingFailed(String, Error)
    case decodingFailed(String, Any.Type, Error)
    case encodingFailed(Any.Type, Error)
    case dataSavingFailed(String, Error)
}
