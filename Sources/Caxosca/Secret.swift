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
    @State private var erreur = ""

    public init(_ action: ActionSecrete, _ resultat:Binding<String>){
        self.action = action
        _resultat = resultat
    }
    public var body:some View {
        VStack{
            if client.serveurIndisponible {
                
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
                
            } else {
                Button(ActionSecrete.all[action.code] ?? "valider") {
                    Task {
                        await traiter()
                    }
                }
                
            }
        }
    }
    
    private func traiter() async {
        do {
            resultat = try await client.traiter( action.data, action.code ) ?? "échec"

        } catch {
            erreur = error.localizedDescription
        }
    }
    
   
}

struct SecretPreview: View {
    
    var action : ActionSecrete
    @State var resultat = ""
    init (_ action:ActionSecrete) {
        self.action = action
    }
    var body:some View {
        VStack {
            Secret(action, $resultat)
            Text(resultat)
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
