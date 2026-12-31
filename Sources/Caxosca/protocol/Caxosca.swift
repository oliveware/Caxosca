//
//  Caxosca.swift
//  testCaxosca
//
//  Created by Herve Crespel on 19/11/2026.
//
import Foundation
import Combine



@MainActor
final class Caxosca: ObservableObject, ClientProtocol {

    @Published private(set) var secret: String?
    @Published private(set) var actions: [String] = []
    @Published private(set) var dialogueOuvert = false
    @Published var serveurIndisponible = false
    @Published var messageErreur: String?

    private let url: URL
    private let userkey: String
    
    init(_ secret:Bool, _ userkey:String) {
        url =  secret ? Endpoint.secret.url : Endpoint.acces.url
        self.userkey = userkey
    }
    
    init(_ userkey:String) {
        url = Endpoint.agregation.url
        self.userkey = userkey
    }

    init(url: URL, userkey: String) {
        self.url = url
        self.userkey = userkey
    }

    // Structure d'une requête CAXO.
    private struct Caxo: Encodable {
        let action: String
        let data: ActionData
        let secret: String
    }

    // Structure d'une erreur serveur.
    private struct Erreur: Decodable {
        let erreur: Bool
        let code: String
    }

    // Envoi d'une requête et réception d'OSCA.
    private func envoyer( _ data: ActionData, _ code : String
    ) async throws -> Osca {

        let cle = code == "L"
            ? userkey
            : secret

        guard let cle else {
            throw CaxoscaError.cleAbsente
        }

        var request = URLRequest(url: url)

        request.httpMethod = "POST"

        request.setValue(
            "application/json",
            forHTTPHeaderField: "Content-Type"
        )

        let caxo = Caxo(
            action: code,
            data: data,
            secret: cle
        )

        request.httpBody = try JSONEncoder().encode(caxo)
        do {
            let (responseData, response) =
                try await URLSession.shared.data(for: request)
            
            serveurIndisponible = false
            
                /*print ("HTTP response", response)
                if let contenu = String(data: responseData, encoding:.utf8) {
                    print ("Réponse serveur", contenu)
                }*/

            guard let http = response as? HTTPURLResponse else {
                throw CaxoscaError.reponseInvalide
            }

            guard (200...299).contains(http.statusCode) else {

                if let erreur = try? JSONDecoder().decode(
                    Erreur.self,
                    from: responseData
                ) {
                    throw CaxoscaError.serveur(erreur.code)
                }

                let message = String(data: responseData, encoding: .utf8) ?? ""
                       throw CaxoscaError.reponseHTTP(http.statusCode, message)
            }

            let osca = try JSONDecoder().decode(
                Osca.self,
                from: responseData
            )

            // Mise à jour de la clé uniquement après décodage valide.
            secret = osca.secret
            actions = osca.actions

            return osca
        } catch let erreur as URLError {
            serveurIndisponible = true
            messageErreur = "Serveur CaxOsca indisponible. Vérifiez que le serveur est démarré et accessible."

            throw erreur

        } catch {
            messageErreur = error.localizedDescription
            throw error
        }
    }

    // Ouverture du dialogue.
    func ouvrir() async throws -> Osca {

        guard !dialogueOuvert else {
            throw CaxoscaError.dialogueDejaOuvert
        }
        dialogueOuvert = true
        
        return try await envoyer( ActionData(), "L" )
    }

    // Exécution d'une action.
    func executer( _ data: ActionData, _ code:String
    ) async throws -> Osca {

        guard dialogueOuvert else {
            throw CaxoscaError.dialogueFerme
        }

        guard actions.contains(code) else {
            throw CaxoscaError.actionNonAutorisee
        }
        
        return try await envoyer( data, code )
    }

    // Fermeture locale du dialogue.
    func fermer() {
        secret = nil
        actions = []
        dialogueOuvert = false
    }
    
    func traiter(_ data:ActionData, _ code:String) async throws -> String? {
        do {
            
            let open = try await ouvrir()
            
            guard open.actions.contains(code) else {
                throw CaxoscaError.actionNonAutorisee
            }

            let osca = try await executer( data, code )

            fermer()
            messageErreur = ""
            
            return osca.data

        } catch {
            messageErreur = error.localizedDescription
            return nil
        }
    }
}


