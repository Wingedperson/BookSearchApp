//
//  FavoritesView.swift
//  BookSearchApp
//
//  Created by woodsj on 3/30/26.
//


import SwiftUI

struct FavoritesView: View {
    
    @StateObject var vm = FavoritesViewModel()
    
    var body: some View {
        NavigationView {
            List {
                ForEach(vm.favorites, id: \.self) { book in
                    VStack(alignment: .leading) {
                        Text(book.title ?? "")
                        Text(book.authors ?? "")
                            .font(.subheadline)
                    }
                }
                .onDelete { indexSet in
                    for index in indexSet {
                        let book = vm.favorites[index]
                        vm.remove(book: book)
                    }
                }
            }
            .onAppear {
                vm.loadFavorites()
            }
            .navigationTitle("Favorites")
        }
    }
}