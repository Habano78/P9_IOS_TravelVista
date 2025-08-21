//
//  ListView.swift
//  TravelVista
//
//  Created by Perez William on 20/08/2025.
//

// ListView.swift
import SwiftUI

struct ListView: View {
        // On déclare une propriété qui va contenir nos données.
        // Le Service() charge les données du JSON une seule fois.
        let regions: [Region] = Service().load("Source.json")
        
        var body: some View {
                NavigationView {
                        List {
                                // On crée une première boucle pour parcourir chaque REGION (Europe, Asie...)
                                ForEach(regions, id: \.name) { region in
                                        
                                        // On crée une Section pour chaque région
                                        Section(header: Text(region.name)) {
                                                
                                                // On crée une deuxième boucle pour parcourir les PAYS de cette région
                                                ForEach(region.countries, id: \.name) { country in
                                                        
                                                        // Pour chaque pays, on crée une CountryRowView en lui passant les données
                                                        CountryRowView(country: country)
                                                }
                                        }
                                }
                        }
                        .listStyle(.grouped)
                        .navigationTitle("Liste de voyages")
                        .padding(.vertical, 2)
                        .padding(.horizontal, 2)
                }
        }
}

#Preview {
        ListView()
}
