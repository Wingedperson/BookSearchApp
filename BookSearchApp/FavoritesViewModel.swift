//
//  FavoritesViewModel.swift
//  BookSearchApp
//
//  Created by woodsj on 3/30/26.
//


import Foundation
internal import Combine

class FavoritesViewModel: ObservableObject {
    
    @Published var favorites: [BookEntity] = []
    
    func loadFavorites() {
        favorites = CoreDataManager.shared.fetchFavorites()
    }
    
    func add(book: Book) {
        CoreDataManager.shared.addFavorite(book: book)
        loadFavorites()
    }
    
    func remove(book: BookEntity) {
        CoreDataManager.shared.removeFavorite(book: book)
        loadFavorites()
    }
}
