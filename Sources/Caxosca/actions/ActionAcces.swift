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
    var data = ActionData()
    
    init() { code = "L" }
    
    init(key: String, content: String, type: String, codage: String) {
        code = "T"
        data.key = key
        data.content = content
        data.type = type
        data.codage = codage
    }
    
    init(key: String, type: String) {
        code = "D"
        data.key = key
        data.type = type
    }
    
    init(code:String, key: String, content: String) {
        self.code = code
        data.key = key
        data.content = content
    }

}
