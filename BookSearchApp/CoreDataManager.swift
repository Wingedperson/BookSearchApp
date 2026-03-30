//
//  CoreDataManager.swift
//  BookSearchApp
//
//  Created by woodsj on 3/30/26.
//


import Foundation
internal import CoreData

class CoreDataManager {
    
    static let shared = CoreDataManager()
    let context = PersistenceController.shared.container.viewContext
    
    func fetchFavorites() -> [BookEntity] {
        let request: NSFetchRequest<BookEntity> = BookEntity.fetchRequest()
        return (try? context.fetch(request)) ?? []
    }
    
    func addFavorite(book: Book) {
        let entity = BookEntity(context: context)
        entity.id = book.id
        entity.title = book.title
        entity.authors = book.authorsText
        entity.publisher = book.publisher
        entity.coverURL = book.coverURL
        
        save()
    }
    
    func removeFavorite(book: BookEntity) {
        context.delete(book)
        save()
    }
    
    private func save() {
        try? context.save()
    }
}
