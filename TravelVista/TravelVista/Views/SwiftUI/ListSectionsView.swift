//
//  ListView.swift
//  TravelVista
//
//  Created by Perez William on 20/08/2025.
//

// ListView.swift
import SwiftUI

struct ListView: View {
        //Le Service() charge les données du JSON une seule fois.
        let regions: [Region] = Service().load("Source.json")
        
        var body: some View {
                NavigationView {
                        List {
                                ForEach(regions, id: \.name) { region in
                                        Section(header: Text(region.name)) {
                                                
                                                ForEach(region.countries, id: \.name) { country in
                                                        /// On enveloppe chaque cellule dans un NavigationLink
                                                            NavigationLink(destination: DetailViewControllerRepresentable(country: country)) {
                                                                /// Le contenu visible du lien est la cellule
                                                                CountryRowView(country: country)
                                                            }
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
