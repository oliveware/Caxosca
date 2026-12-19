//
//  Error.swift
//  testCaxosca
//
//  Created by Herve Crespel on 19/11/2026.
//
import SwiftUI

enum CaxoscaError: Error {
    
    case urlInvalide
    
    case serveur(String)
    
    case transport(Error)
    case erreurReseau(String)
    case reponseHTTP(Int, String)
    case httpStatus(Int)
    
    case cleAbsente
    case reponseInvalide
    case dialogueDejaOuvert
    case dialogueFerme
    case actionNonAutorisee
    
    case echectraiter
    case echectransform
    case jsonInvalide(String)
    case decoding(Error)
    case encoding(Error)

    var errorDescription: String? {
        switch self {
        case .urlInvalide:
            return "URL du serveur invalide"
            
        case .serveur(let message):
            return "pb serveur : \(message)"
            
        case .transport(let error): return error.localizedDescription
        case .erreurReseau(let message):
            return "Erreur réseau : \(message)"
        case .httpStatus(let code): return "Le serveur a retourné le code \(code)."
        case .reponseHTTP(let code, let message):
            return "Erreur HTTP \(code) : \(message)"
       
        case .echectraiter:
            return "échec traiter"
        case .echectransform:
            return "échec transformation"
        case .reponseInvalide:
            return "La réponse du serveur est incomplète"
        case .cleAbsente:
            return "clé absente"
        case .dialogueDejaOuvert:
            return "dialogue déjà ouvert"
        case .dialogueFerme:
            return "dialogue fermé"
        case .actionNonAutorisee:
            return "action non autorisée"
        
            
        case .jsonInvalide(let message):
            return "Réponse JSON invalide : \(message)"
        case .decoding(let error): return "Impossible de  décoder\n\(String(describing:error))"
        case .encoding(let error): return "Impossible de coder\n\(error)"
        }
    }
}

