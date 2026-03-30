//
//  ContentView.swift
//  BookSearchApp
//
//  Created by woodsj on 3/30/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            SearchView()
                .tabItem {
                    Text("Search")
                }
            
            FavoritesView()
                .tabItem {
                    Text("Favorites")
                }
        }
    }
}
