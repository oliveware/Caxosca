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

   public init() {}
    

   public func fetch(_ name:String) async throws -> [T] {
       let api = Caxosca( APIConfiguration.acces )
        let action = ActionAcces(key:name, type:"J"  )
        guard let string = try await api.traiter(action.data, action.code)
                else {
                    throw CaxoscaError.echectraiter
                }
        guard let data = string.data(using: .utf8) else {
            throw CaxoscaError.echectransform
        }
        do {
            return try JSONDecoder.api.decode([T].self, from: data)
        } catch {
            throw CaxoscaError.decoding(error)
        }
    }
    
    public func read(_ id:Int, _ type:String) async throws -> T {
        let api = Caxosca( APIConfiguration.secret )
        let action = ActionSecrete("V", key:String(id), type:type)
        return try decoder(verifier(await api.traiter(action.data, action.code)))
    }
    
    public func create(_ item:T, _ type:String) async throws -> Int {
        let api = Caxosca( APIConfiguration.secret )
        let action = ActionSecrete(content:try encoder(item), type:type)
        let reponse = try verifier(await api.traiter(action.data, action.code))
        guard let id = Int(reponse) else {
                    throw CaxoscaError.echectransform
                }
        return id
    }
    
    public func update(_ id:Int,_ item:T, _ type:String) async throws -> Bool {
        let api = Caxosca( APIConfiguration.secret )
        let action = ActionSecrete(key:String(id), content:try encoder(item), type:type)
        let reponse = try verifier(await api.traiter(action.data, action.code))
        return reponse == "done"
    }
    public var updateError : Error {
        CaxoscaError.echectraiter
    }

    
    private func verifier(_ r: String?) throws -> String {
        guard let r else { throw CaxoscaError.echectraiter}
        return r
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



