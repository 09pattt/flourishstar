//
//  ContentView.swift
//  Flourish
//
//  Created by พัดพัด on 20/12/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            Tab("Home", systemImage: "house.fill") {
                NavigationStack {
                    HomeView()
                }
            }
            Tab("Progress", systemImage: "bolt.fill") {
                Label("Progress", systemImage: "progress.indicator")
            }
            Tab("Town", systemImage: "building.2.fill") {
                Label("Town", systemImage: "star.fill")
            }
        }
    }
}

#Preview {
    ContentView()
}
