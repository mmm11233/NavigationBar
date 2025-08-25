//
//  ContentView.swift
//  NavigationBar
//
//  Created by Mariam Joglidze on 25.08.25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                Text("Hello world")
                    .font(.largeTitle)
                    .fontWeight(.semibold)
            }
            .navigationTitle("Its my App")
            .toolbarBackground(.purple, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    NavigationLink {
                        SettingsView()
                    } label: {
                        Label("Settings", systemImage: "gearshape")
                            .labelStyle(.iconOnly)
                            .foregroundColor(.white)
                    }
                }
            }
        }
    }
}

struct SettingsView: View {
    var body: some View {
        VStack(spacing: 20) {
            Text("Settings")
                .font(.title)
                .padding()
            
            Text("Navigation bar is hidden")
                .foregroundStyle(.secondary)
        }
        .toolbar(.hidden, for: .navigationBar)
    }
}

#Preview {
    ContentView()
}
