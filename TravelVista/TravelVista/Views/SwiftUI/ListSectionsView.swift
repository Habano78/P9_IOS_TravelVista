//
//  ListView.swift
//  TravelVista
//
//  Created by Perez William on 20/08/2025.
//

import SwiftUI

struct ListView: View {
        var body: some View {
                NavigationView {
                        List {
                                Section(header: Text("Europe")) {
                                        CountryRowView()
                                }
                                Section(header: Text("Asie")) {
                                        CountryRowView()
                                }
                                Section(header: Text("Amerique")) {
                                        CountryRowView()
                                }
                        }
                        .listStyle(.grouped) // Applique un style visuel à la liste
                        .navigationTitle("Liste de voyages") // Ajoute le titre
                }
                Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
        }
}

#Preview {
        ListView()
}
