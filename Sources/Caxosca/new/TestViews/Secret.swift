//
//  ContentView.swift
//  testCaxosca
//
//  Created by Herve Crespel on 19/11/2026.
//

import SwiftUI
import UniformTypeIdentifiers

public struct Secret: View {

    @StateObject private var client = Client(
        url: URL(string: "http://192.168.1.41:3500/private")!,
        cleAcces: "cle123"
    )

    @State private var resultat = ""
    @State private var erreur = ""
    @State private var upload = false
   // @State private var uploadata: [String: AnyCodable] = [:]
    public init() {}
    public var body:some View {
        if client.serveurIndisponible {
            VStack{
                Label {
                    Text("Coffre-fort arrêté ou inaccessible")
                } icon: {
                    Image(systemName: "exclamationmark.triangle.fill")
                }
                .foregroundColor(.red)
                Button("restart"){
                    client.serveurIndisponible = false
                    client.fermer()
                }
            }
        } else {
            dialogue
        }
    }

    var dialogue: some View {
        VStack(spacing: 20) {

            if !client.dialogueOuvert {
                Button("Ouvrir le dialogue") {
                    Task {
                        await ouvrir()
                    }
                }
            } else {
                
                Text("Actions disponibles :")
                    .font(.headline)
                HStack{
                    ForEach(client.actions, id: \.self) { action in
                        if action == "T" {
                            Button("Ranger") { upload = true }
                                .fileImporter(
                                    isPresented: $upload,
                                    allowedContentTypes: [.item]
                                ) { resultat in
                                    switch resultat {
                                    case .success(let url):
                                        Task {
                                          //  await uploader(url)
                                        }
                                    case .failure(let erreur):
                                        print(erreur)
                                    }
                                }
                        } else {
                            if let label = ActionSecrete.all[action] {
                                Button(label) {
                                    Task {
                                        await executer(action)
                                    }
                                }
                            }
                        }
                    }
                }
                
                Divider()
                
                ScrollView {
                    Text(resultat)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding()
                }
                
                if !erreur.isEmpty {
                    Text(erreur)
                        .foregroundColor(.red)
                }
                
                Button("Fermer le dialogue") {
                    client.fermer()
                    resultat = ""
                    erreur = ""
                }
            }
        }
    }

    private func ouvrir() async {
        do {
            let osca = try await client.ouvrir()

            resultat = String( describing: osca )

            erreur = ""

        } catch {
            erreur = error.localizedDescription
        }
    }

    private func executer(_ codaction: String) async {
        do {
            var action:ActionSecrete
            switch codaction {
            case "D" : action = ActionSecrete("D",key:"assurances", type:"articleref")
            case "V" : action = ActionSecrete("V", key:"P1", type:"P")
            case "N" : action = ActionSecrete(content:versement, type:"P")
            case "M" : action = ActionSecrete(key:"P1", content:vupdate, type:"P")
            default: action = ActionSecrete()
            }

            let osca = try await client.executer( action )

            resultat = String(
                osca.data
            )

            erreur = ""

        } catch {
            erreur = error.localizedDescription
        }
    }
    
   
}

#Preview {
    SecretNetwork().frame(width:600, height:300)
}
