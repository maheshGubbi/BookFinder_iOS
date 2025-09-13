//
//  ContentView.swift
//  BookFinder
//
//  Created by MaheshGubbi on 1o/09/25.
//

import SwiftUI

// This file is no longer used as we've moved to a clean architecture structure
// The main view is now BookSearchView

struct ContentView: View {
    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Hello, world!")
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
