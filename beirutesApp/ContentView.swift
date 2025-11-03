//
//  ContentView.swift
//  beirutesApp
//
//  Created by Enzo Enrico on 03/11/25.
//

import SwiftUI

struct ContentView: View {
    @State var beiruteJump: Bool = false
    var body: some View {
        VStack {
            Image(.beirute)
                .resizable()
                .aspectRatio(contentMode: .fit)
            Text("Hello, beirute")
                .font(.title)
            
            Button(action: {
                self.beiruteJump.toggle()
            }){
                Label("", systemImage: "figure.snowboarding.circle.fill")
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
