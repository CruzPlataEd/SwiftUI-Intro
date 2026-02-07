//
//  PokemonLoaderServices.swift
//  SwiftUIIntro
//
//  Created by Eduardo Cruz on 31/01/26.
//

import Foundation

struct Pokemon: Codable, Identifiable{
    let id: Int
    let name: String
    let num: String
    let img: String
}

class PokemonLoaderServices{
    private(set) var pokemon: [Pokemon] = []
    public static var shared = PokemonLoaderServices()
    
    private init(){
        loadPokemon()
    }
    
    func loadPokemon(){
        pokemon = load("pokemon_list.json")
    }
    
    func load<T: Decodable>(_ fileName: String) -> T{
        guard let fileURL = Bundle.main.url(forResource: fileName, withExtension: nil) else {
            fatalError("Cannot find file \(fileName)")
        }
        
        let data: Data
        do{
            data = try Data(contentsOf: fileURL)
        }catch{
            fatalError("Couln't load \(fileName)")
        }
        
        do{
            let decoder = JSONDecoder()
            return try decoder.decode(T.self, from: data)
        }catch{
            fatalError("Could't decode \(fileName) error: \(error.localizedDescription)")
        }
    }
}
