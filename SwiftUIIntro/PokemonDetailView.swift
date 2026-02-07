//
//  PokemonDetailView.swift
//  SwiftUIIntro
//
//  Created by Eduardo Cruz on 31/01/26.
//

import SwiftUI

struct PokemonDetailView: View{
    let pokemon: Pokemon
    
    var body: some View{
        VStack{
            CircleImage()
            VStack{
                Text(pokemon.name)
                    .font(.title)
                    .fontWeight(.bold)
                HStack{
                    Text(pokemon.num)
                    Spacer()
                    Text("\(pokemon.id)")
                }
            }
        }
    }
}

#Preview{
    PokemonDetailView(pokemon: PokemonLoaderServices.shared.pokemon[24])
        .padding()
}
