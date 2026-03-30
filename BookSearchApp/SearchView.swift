//
//  SearchView.swift
//  BookSearchApp
//
//  Created by woodsj on 3/30/26.
//


import SwiftUI

struct SearchView: View {
    
    @StateObject var vm = SearchViewModel()
    @StateObject var favVM = FavoritesViewModel()
    
    var body: some View {
        NavigationView {
            VStack {
                
                TextField("Search books...", text: $vm.query)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding()
                
                Button("Search") {
                    Task {
                        await vm.search()
                    }
                }
                
                if vm.isLoading {
                    ProgressView()
                }
                
                List(vm.books) { book in
                    VStack(alignment: .leading) {
                        Text(book.title)
                        Text(book.authorsText)
                            .font(.subheadline)
                        
                        Button("Favorite") {
                            favVM.add(book: book)
                        }
                    }
                }
            }
            .navigationTitle("Search Books")
        }
    }
}