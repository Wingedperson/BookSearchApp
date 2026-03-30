//
//  APIService.swift
//  BookSearchApp
//
//  Created by woodsj on 3/30/26.
//


import Foundation

class APIService {
    
    func searchBooks(query: String) async throws -> [Book] {
        let urlString = "https://openlibrary.org/search.json?q=\(query)"
        guard let url = URL(string: urlString.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed)!) else {
            return []
        }
        
        let (data, _) = try await URLSession.shared.data(from: url)
        
        let decoded = try JSONDecoder().decode(SearchResponse.self, from: data)
        
        return decoded.docs.map {
            Book(
                id: $0.key,
                title: $0.title,
                authors: $0.author_name ?? [],
                publisher: $0.publisher?.first ?? "Unknown",
                coverURL: nil
            )
        }
    }
}

struct SearchResponse: Codable {
    let docs: [Doc]
}

struct Doc: Codable {
    let key: String
    let title: String
    let author_name: [String]?
    let publisher: [String]?
}