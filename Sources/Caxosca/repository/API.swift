//
//  API.swift
//  Caxosca
//
//  Created by Herve Crespel on 16/12/2026.
//
import Foundation

/*protocol RESTProtocol: Sendable {
    func get<T: Decodable>(_ path: String) async throws -> T
    func post<Body: Encodable, Response: Decodable>(
        _ path: String,
        body: Body
    ) async throws -> Response
}*/

protocol ClientProtocol: Sendable {
    func traiter(_ data:ActionData, _ code:String) async throws -> String?
}

struct Endpoint: Sendable {
    let http: String
    let address: String
    let port : Int
    let path : String
    //let bearerToken: String?
    
    var url:URL {
        URL(string: http + address + ":" + String(port) + "/" +  path)!
    }
    
    
    init(_ address:String, _ net:Netkind, _ secure : Bool = false ) {
        self.address = address
        http = secure ? "https://" : "http://"
        port = net.port
        path = net.path
    }
    
    static let secret = Endpoint("192.168.1.41", .secret)
    
    static let acces = Endpoint("192.168.1.41", .acces)
    
    static let agregation = Endpoint("192.168.1.41", .agregation)
}

enum Netkind {
    
    static let local = "http://192.168.1.41"
    case secret, acces, agregation
    
    var port: Int {
        switch self {
        case .secret        : 3500
        case .acces         : 4000
        case .agregation    : 5000
        }
    }
    
    var path: String {
        switch self {
        case .secret        : "private"
        case .acces         : "distribution"
        case .agregation    : "agregation"
        }
    }
}
