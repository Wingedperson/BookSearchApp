//
//  SearchViewModel.swift
//  BookSearchApp
//
//  Created by woodsj on 3/30/26.
//


import Foundation
internal import Combine

@MainActor
class SearchViewModel: ObservableObject {
    
    @Published var query = ""
    @Published var books: [Book] = []
    @Published var isLoading = false
    
    private let api = APIService()
    
    func search() async {
        if query.isEmpty { return }
        
        isLoading = true
        do {
            books = try await api.searchBooks(query: query)
        } catch {
            books = []
        }
        isLoading = false
    }
}
