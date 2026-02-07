//
//  PokemonEnviroment.swift
//  SwiftUIIntro
//
//  Created by Eduardo Cruz on 31/01/26.
//

import SwiftUI

public typealias PokemonSoundAction = (() -> Void)?

public struct PokemonSoundEnviroment: EnvironmentKey {
    public static let defaultValue: PokemonSoundAction = {
        print("playing a pokemon sound is not implemented in this enviroment")
    }
}

public extension EnvironmentKey{
//    var pokemonSoundAction: PokemonSoundAction {
//        //get { self[PokemonSoundEnviroment.self] }
//        //set { self[PokemonSoundEnviroment.self] = newValue }
//    }
}

