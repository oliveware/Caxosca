//
//  Action.swift
//  Caxosca
//
//  Created by Herve Crespel on 25/11/2026.
//
import SwiftUI

@MainActor
public struct ActionSecrete: Codable {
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
    
    static func client(_ user:String) -> Caxosca {
        return Caxosca(
            url: URL(string: "http://192.168.1.41:3500/private")!,
            cleAcces: user
        )
    }
    
    var code: String
    var data = ActionData()
    
    init() { code = "L" }
    
    public init(key: String, content: String, type: String, codage: String) {
        code = "T"
        data.key = key
        data.content = content
        data.type = type
        data.codage = codage
    }
    
    public init(_ code:String, key: String, type: String) {
        self.code = code
        data.key = key
        data.type = type
    }
    
    public init(content: String, type: String) {
        code = "N"
        data.content = content
        data.type = type
    }
    
    public init(key: String, content:String, type: String) {
        code = "M"
        data.key = key
        data.content = content
        data.type = type
    }
    
    public init(key: String) {
        code = "S"
        data.key = key
    }
    
    public init(key: String, content:String) {
        code = "P"
        data.key = key
        data.content = content
    }
    
    public func traiter(_ user:String) async -> (s:String, err:String) {
        do {
            if let success = try await ActionSecrete.client(user).traiter( data, code ) {
                return (s:success, err:"")
            } else {
                return (s:"", err:"échec")
            }
        } catch {
            return (s:"", err : error.localizedDescription)
        }
    }

    
    /*var data: [String: AnyCodable] {
        var data: [String: AnyCodable] = [:]
        if let key = key { data["key"] = AnyCodable(key) }
        if let content = content { data["content"] = AnyCodable(content) }
        if let codage = codage { data["codage"] = AnyCodable(codage) }
        return data
    }*/
    
}
