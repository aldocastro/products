//
//  JSONParser.swift
//  Productos
//
//  Created by Aldo Castro on 11.11.25.
//

import Foundation

protocol JSONParser {
    var filename: String { get }

    func load<T: Codable>() throws -> T
    func save<T: Codable>(_ content: T) throws
}

extension JSONParser {
    var url: URL {
        guard
            let fileURL = Bundle.main.url(
                forResource: filename,
                withExtension: "json"
            )
        else {
            fatalError("Did not find \(filename) in bundle.")
        }
        return fileURL
    }

    func load<T: Codable>() throws -> T {
        let data: Data
        do {
            data = try Data(contentsOf: url)
        } catch {
            throw JSONParserError.dataLoadingFailed(filename, error)
        }

        do {
            return try JSONDecoder().decode(T.self, from: data)
        } catch {
            throw JSONParserError.decodingFailed(filename, T.self, error)
        }
    }

    func save<T: Codable>(_ content: T) throws {
        let data: Data
        do {
            data = try JSONEncoder().encode(content)
        } catch {
            throw JSONParserError.encodingFailed(T.self, error)
        }

        do {
            try data.write(to: url, options: .atomic)
        } catch {
            throw JSONParserError.dataSavingFailed(filename, error)
        }
    }
}
