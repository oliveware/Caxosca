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
        guard let string = try await api.traiter(action.data, action.code)
                else {
                    throw CaxoscaError.echectraiter
                }
        guard let data = string.data(using: .utf8) else {
            throw CaxoscaError.echectransform
        }
        do {
            return try JSONDecoder.api.decode(T.self, from: data)
        } catch {
            throw CaxoscaError.decoding(error)
        }
    }
    public func create(_ item:T, _ type:String) async throws -> Int {
        let api = Caxosca( APIConfiguration.secret )
        let data: Data
        do {
            data = try JSONEncoder.api.encode(item)
        } catch {
            throw CaxoscaError.encoding(error)
        }
        guard let string = String(data: data, encoding: .utf8)
                else { throw CaxoscaError.echectransform }
        let action = ActionSecrete(content:string, type:type)
        guard let id = try await api.traiter(action.data, action.code)
                else {
                    throw CaxoscaError.echectraiter
                }
        return Int(id) ?? 0
    }
    public func update(_ id:Int, _ item:T, _ type:String) async throws -> Bool {
        let api = Caxosca( APIConfiguration.secret )
        let data: Data
        do {
            data = try JSONEncoder.api.encode(item)
        } catch {
            throw CaxoscaError.encoding(error)
        }
        guard let string = String(data: data, encoding: .utf8)
                else { throw CaxoscaError.echectransform }
        let action = ActionSecrete(key:String(id), content:string, type:type)
        guard let response = try await api.traiter(action.data, action.code)
            else { throw CaxoscaError.echectraiter }
        return response == "done"
    }
}



