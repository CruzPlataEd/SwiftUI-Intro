//
//  PokemonList.swift
//  SwiftUIIntro
//
//  Created by Eduardo Cruz on 31/01/26.
//

import SwiftUI

struct PokemonList: View{
    let pokemon = PokemonLoaderServices.shared.pokemon
    
    var body: some View{
        List{
            ForEach(pokemon){ pokemon in
                PokemonRow(pokemon: pokemon)
            }
            
        }
        .listStyle(.insetGrouped)
    }
}

#Preview {
    PokemonList()
}
