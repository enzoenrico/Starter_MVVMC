//
//  ContentView.swift
//  beirutesApp
//
//  Created by Enzo Enrico on 03/11/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            Image(.beirute)
                .resizable()
                .aspectRatio(contentMode: .fit)
            Text("Hello, beirute")
                .font(.title)
            
            ExampleView()
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
