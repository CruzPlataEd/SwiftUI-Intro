//
//  ContentView.swift
//  SwiftUIIntro
//
//  Created by Eduardo Cruz on 31/01/26.
//

import SwiftUI

struct ContentView: View {
    
    let pokemon = PokemonLoaderServices.shared.pokemon
    
    var body: some View {
        NavigationSplitView{
            List{
                ForEach(pokemon){ pokemon in
                    NavigationLink{
                        PokemonDetailView(pokemon: pokemon)
                    }label: {
                        PokemonRow(pokemon: pokemon)
                    }
                }
            }
        } detail: {
            Text("Select a pokemon")
        }
    }
}

#Preview {
    ContentView()
}
