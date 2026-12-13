//
//  Action.swift
//  Caxosca
//
//  Created by Herve Crespel on 25/11/2026.
//
import SwiftUI

struct ActionSecrete: Codable {
    static let all = [
    "L" : "Login",
    "U" : "Ranger",
    "D" : "Consulter",
    "N" : "Ajouter",
    "M" : "Modifier",
    "V" : "Lire",
    "E" : "Invalider",
    "S" : "Créer",
    "P" : "Activer",
    ]
    
    var code: String
    var key: String?
    var content: String?
    var type: String?
    var codage:String?
    
    init() { code = "L" }
    
    init(key: String, content: String, type: String, codage: String) {
        code = "T"
        self.key = key
        self.content = content
        self.type = type
        self.codage = codage
    }
    
    init(_ code:String, key: String, type: String) {
        self.code = code
        self.key = key
        self.type = type
    }
    
    init(content: String, type: String) {
        code = "N"
        self.content = content
        self.type = type
    }
    
    init(key: String, content:String, type: String) {
        code = "M"
        self.key = key
        self.content = content
        self.type = type
    }
    
    init(key: String) {
        code = "S"
        self.key = key
    }
    
    init(key: String, content:String) {
        code = "P"
        self.key = key
        self.content = content
    }
    
    /*var data: [String: AnyCodable] {
        var data: [String: AnyCodable] = [:]
        if let key = key { data["key"] = AnyCodable(key) }
        if let content = content { data["content"] = AnyCodable(content) }
        if let codage = codage { data["codage"] = AnyCodable(codage) }
        return data
    }*/
    
}
