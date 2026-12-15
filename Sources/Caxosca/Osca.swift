//
//  Caxosca.swift
//  testCaxosca
//
//  Created by Herve Crespel on 19/11/2026.
//



struct Osca: Codable {
    let actions: [String]       // codes des actions possibles
    let data: String
    let secret: String
    
    struct Data: Codable {
        let message: String
        let parametres:String
    }
}






