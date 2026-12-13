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
    @State var action: ActionSecrete
    @Binding private var resultat : String
    @Binding var cancel: Bool
    @State private var erreur = ""

    public init(_ action: ActionSecrete, _ resultat:Binding<String>, _ cancel:Binding<Bool>){
        self.action = action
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
            resultat = try await client.traiter( action.data, action.code ) ?? "échec"

        } catch {
            erreur = error.localizedDescription
        }
        cancel = false
    }
    
   
}

struct SecretPreview: View {
    
    var action : ActionSecrete
    @State var resultat = ""
    @State var cancel = false
    
    init (_ action:ActionSecrete) {
        self.action = action
    }
    var body:some View {
        VStack(spacing:30) {
            Text(ActionSecrete.all[action.code] ?? "?").font(.title)
            
            Secret(action, $resultat, $cancel)
            if !cancel {
                Text(resultat)
            }
        }
    }
}

#Preview ("lire"){
    SecretPreview(ActionSecrete("V", key:"P1", type:"V")).frame(width:600, height:300)
}
#Preview ("ecrire"){
    SecretPreview(ActionSecrete(content:versement, type:"P")).frame(width:600, height:300)
}
#Preview ("maj"){
    SecretPreview(ActionSecrete(key:"2", content:vupdate, type:"V")).frame(width:600, height:300)
}
