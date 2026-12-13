//
//  Osca0.swift
//  Caxosca
//
//  Created by Herve Crespel on 12/12/2026.
//

struct Osca0: Codable {
    let actions: [String]       // codes des actions possibles
    let data: [String: AnyCodable]
    let secret: String
}
