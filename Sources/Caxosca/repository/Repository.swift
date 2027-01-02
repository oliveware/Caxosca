//
//  Repository.swift
//  Caxosca
//
//  Created by Herve Crespel on 16/12/2026.
//

import Foundation
import Combine




@MainActor
public final class Repository<T:Codable> {

    public init(_ userkey:String, _ secret:Bool = true) {
       api = Caxosca(secret, userkey)
    }
    
    let api : Caxosca
    
   public func fetch(_ name:String) async throws -> [T] {
        let action = ActionAcces(key:name, type:"J"  )
        guard let string = try await api.traiter(action.data, action.code)
                else {
                    throw CaxoscaError.echectraiter
                }
       return try decoder(string)
    }
    public func readall(_ type:String) async throws -> [T] {
        let action = ActionSecrete("V", key:"*", type:type)
       // return try decoder(await envoyer(action))
        let data = try await envoyer(action)
        do {
            return try JSONDecoder.api.decode([T].self, from: Data(data.utf8))
        } catch {
            throw CaxoscaError.decoding(error)
        }
    }
    
    public func read(_ id:Int, _ type:String) async throws -> T {
        let action = ActionSecrete("V", key:String(id), type:type)
        return try decoder(await envoyer(action))
    }
    
    public func create(_ item:T, _ type:String) async throws -> Int {
        let action = ActionSecrete(content:try encoder(item), type:type)
        guard let id = Int(try await envoyer(action)) else {
            throw CaxoscaError.echectransform
        }
        return id
    }
    
    public func update(_ id:Int,_ item:T, _ type:String) async throws {
        let action = ActionSecrete(key:String(id), content:try encoder(item), type:type)
        guard try await envoyer(action) == "done" else {
            throw CaxoscaError.echectraiter
        }
    }

    private func envoyer (_ action:ActionSecrete) async throws -> String {
        guard let reponse = try await api.traiter(action.data, action.code) else {
            throw CaxoscaError.echectraiter
        }
        return reponse
    }
    
    private func encoder(_ item:T) throws -> String {
        do {
            return String(decoding: try JSONEncoder.api.encode(item), as:UTF8.self)
        } catch {
            throw CaxoscaError.encoding(error)
        }
    }
    private func decoder<U: Decodable>(_ s:String) throws -> U {
        do {
            return try JSONDecoder.api.decode(U.self, from: Data(s.utf8))
        } catch {
            throw CaxoscaError.decoding(error)
        }
    }
}



