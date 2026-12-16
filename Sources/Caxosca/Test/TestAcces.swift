//
//  TestFetch.swift
//  Caxosca
//
//  Created by Herve Crespel on 16/12/2026.
//

import SwiftUI
import UniformTypeIdentifiers

// première architecture
public struct TestAcces: View {

    @StateObject private var client = Caxosca(
        APIConfiguration.acces
    )
    @Binding private var resultat : String
    @Binding var cancel: Bool
    @State private var erreur = ""

    public init( _ resultat:Binding<String>, _ cancel:Binding<Bool>){
        _resultat = resultat
        _cancel = cancel
    }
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
                HStack {
                    Button("annuler") { cancel = true }
                    Spacer()
                    Button("valider") {
                        Task { await traiter() }
                    }
                }.padding(.horizontal, 50)
            
            }
        
    }
    
    private func traiter() async {
        do {
          //  let repo = Repository(api: client)
            let action = ActionAcces(key:"products", type:"J"  )
          //  resultat = try await repo.fetch() ?? ""
            resultat = try await client.traiter(action.data, action.code) ?? "échec"
        } catch {
            erreur = error.localizedDescription
        }
        cancel = false
    }
}

struct TestAccesPreview: View {

    @State var resultat = ""
    @State var cancel = false

    var body:some View {
        VStack(spacing:30) {
            
            TestAcces($resultat, $cancel)
            
            if !cancel {  ScrollView {Text(resultat) } }
        }
    }
}

#Preview ("lire"){
    TestAccesPreview().frame(height:400)
}
