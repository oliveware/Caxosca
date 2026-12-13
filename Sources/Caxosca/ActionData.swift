//
//  ActionData.swift
//  Caxosca
//
//  Created by Herve Crespel on 13/12/2026.
//
import SwiftUI

struct ActionData : Codable {
    var key: String?
    var content: String?
    var type: String?
    var codage:String?
    
    init() {}
    
    var astring : String {
        let json = try! JSONEncoder().encode(self)
        return String(data:json, encoding:.utf8) ?? ""
    }
}
