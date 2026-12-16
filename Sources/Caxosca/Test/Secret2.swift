//
//  secret2.swift
//  testCaxosca
//
//  Created by Herve Crespel on 19/11/2026.
//

import SwiftUI
import UniformTypeIdentifiers

// vue offrant deux boutons : cancel et valider
public struct Secret2: View {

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
                HStack {
                    Button("annuler") { cancel = true }
                    Spacer()
                    Button("valider") {
                        Task { await traiter() }
                    }
                }.padding(.horizontal, 50)
    }
    private func traiter() async {
        let res = await action.traiter("cle123")
        resultat = res.s
        erreur = res.err

        cancel = false
    }
}

struct Secret2Preview: View {
    
    var action : ActionSecrete
    @State var resultat = ""
    @State var cancel = false
    
    init (_ action:ActionSecrete) {
        self.action = action
    }
    var body:some View {
        VStack(spacing:30) {
            Text(ActionSecrete.all[action.code] ?? "?").font(.title)
            
            Secret2(action, $resultat, $cancel)
            
            if !cancel {  Text(resultat) }
        }
    }
}

#Preview ("lire"){
    Secret2Preview(ActionSecrete("V", key:"P1", type:"V")).frame(width:600, height:300)
}
#Preview ("ecrire"){
    Secret2Preview(ActionSecrete(content:versement, type:"P")).frame(width:600, height:300)
}
#Preview ("maj"){
    Secret2Preview(ActionSecrete(key:"2", content:vupdate, type:"V")).frame(width:600, height:300)
}
