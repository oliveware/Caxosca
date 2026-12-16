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

struct APIConfiguration: Sendable {
    let endpoint: URL
    let bearerToken: String?
    let userkey: String

    static let secret = APIConfiguration(
        endpoint: URL(string: "http://192.168.1.41:3500/private")!,
        bearerToken: nil,
        userkey: "cle123"
    )
    static let acces = APIConfiguration(
        endpoint: URL(string: "http://192.168.1.41:4000/distribution")!,
        bearerToken: nil,
        userkey: "cle123"
    )
}
