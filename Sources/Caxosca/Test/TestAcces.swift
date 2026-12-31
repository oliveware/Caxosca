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
        APIConfiguration.acces, "cle123"
    )
    @State private var resultat = ""
    @Binding var cancel: Bool
    @State private var erreur = ""

    public init(  _ cancel:Binding<Bool>){
        _cancel = cancel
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
                HStack {
                    
                    Button("direct") {
                        Task { await traiter() }
                    }
                    Button("repo") {
                        Task { await repo() }
                    }
                    Button("repo brut") {
                        Task { await repobrut() }
                    }
                }.padding(.horizontal, 50)
                
                ScrollView {Text(resultat) }
                Spacer()
                Button("annuler") { cancel = true ; resultat = "" }
                Text(erreur).foregroundColor(.pink)
            }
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
    
    private func repo() async {
        do {
            let repo = Repository<Product>(true, "cle123")

            let products = try await repo.fetch("products")
            var show = String(products.count) + " produits\n\n"
            for i in 0..<products.count {
                show = show + products[i].show + "\n"
            }
            resultat = show
            
        } catch {
            erreur = error.localizedDescription
        }
        cancel = false
    }
    private func repobrut() async {
        do {
            let repo = Repository<Product>(true, "cle123")

            let products = try await repo.fetch("products")
            resultat = "brut\n" + String(describing: products)
            
        } catch {
            erreur = error.localizedDescription
        }
        cancel = false
    }

}

struct TestAccesPreview: View {

    @State var cancel = false

    var body:some View {
        TestAcces($cancel)
    }
}

#Preview ("lire"){
    TestAccesPreview().frame(width:400,height:400)
}
