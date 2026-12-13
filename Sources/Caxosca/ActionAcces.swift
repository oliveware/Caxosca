//
//  Action.swift
//  Caxosca
//
//  Created by Herve Crespel on 25/11/2026.
//

struct ActionAcces {
    
    static let all = [
    "L" : "Login",
    "U" : "Ranger",
    "D" : "Consulter",
    "S" : "Partager",
    "R" : "Respecter",
    "E" : "Révoquer",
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
    
    init(code:String, key: String, type: String) {
        self.code = code
        self.key = key
        self.type = type
    }
    
    init(code:String, key: String, content: String) {
        self.code = code
        self.key = key
        self.content = content
    }

}
