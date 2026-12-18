//
//  MockAPI.swift
//  Caxosca
//
//  Created by Herve Crespel on 16/12/2026.
//

import Foundation

extension JSONEncoder {
    static var api: JSONEncoder {
        let encoder = JSONEncoder()
        encoder.dateEncodingStrategy = .iso8601
        return encoder
    }
}

extension JSONDecoder {
    static var api: JSONDecoder {
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        return decoder
    }
}
/*
struct MockRESTClient: RESTProtocol {
    func get<T: Decodable>(_ path: String) async throws -> T {
        let products = ProductFixtures.products
        let data = try JSONEncoder.api.encode(products)
        return try JSONDecoder.api.decode(T.self, from: data)
    }

    func post<Body: Encodable, Response: Decodable>(
        _ path: String,
        body: Body
    ) async throws -> Response {
        throw CaxoscaError.httpStatus(501)
    }
}*/

struct Product: Identifiable, Codable, Hashable, Sendable {
    let id: UUID
    let name: String
    let category: String
    let price: Decimal
    let currency: String
    let description: String
    let imageURL: URL?
    let rating: Double

    init(
        name: String,
        price: Decimal,
        
        category: String,
        description: String,
        currency: String = "EUR",
        imageURL: URL? = nil,
        rating: Double = 4.5
    ) {
        self.id = UUID()
        self.name = name
        self.category = category
        self.price = price
        self.currency = currency
        self.description = description
        self.imageURL = imageURL
        self.rating = rating
    }
    
    var show: String {
        name + " : " + description
    }
}

enum ProductFixtures {
    static let products: [Product] = [
        Product(
            name: "Casque audio sans fil",
            
            price: 79.99,
            category: "Électronique",
            description: "Casque Bluetooth confortable avec réduction de bruit et autonomie longue durée.",
            imageURL: nil,
            rating: 4.8
        ),
        Product(
            name: "Montre connectée",
           
            price: 129.99,
            category: "Électronique",description: "Suivi d'activité, notifications et écran haute résolution.",
            imageURL: nil,
            rating: 4.6
        ),
        Product(
            name: "Sac à dos urbain",
            
            price: 49.90,
            category: "Mode", description: "Sac léger et résistant avec compartiment ordinateur portable.",
            imageURL: nil,
            rating: 4.5
        ),
        Product(
            name: "Baskets minimalistes",
            
            price: 89,
            category: "Mode", description: "Baskets polyvalentes au design minimaliste.",
            imageURL: nil,
            rating: 4.7
        ),
        Product(
            name: "Lampe de bureau LED",
            
            price: 34.90,
            category: "Maison", description: "Lampe LED réglable avec plusieurs températures de lumière.",
            imageURL: nil,
            rating: 4.4
        ),
        Product(
            name: "Mug en céramique",
            
            price: 14.90,
            category: "Maison",description: "Mug en céramique au design épuré.",
            imageURL: nil,
            rating: 4.3
        )
    ]
}
