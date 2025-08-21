//
//  CountryRowView.swift
//  TravelVista
//
//  Created by Perez William on 20/08/2025.
//

// CountryRowView.swift
import SwiftUI

struct CountryRowView: View {
        // La vue attend un objet Country en entrée
        let country: Country
        
        var body: some View {
                HStack(spacing: 16) {
                        // On affiche la vraie image
                        Image(country.pictureName)
                                .resizable()
                                .scaledToFit()
                                .frame(width: 40, height: 40)
                                .clipShape(Circle()) // Pour un look plus sympa
                        
                        VStack(alignment: .leading) {
                                // On affiche les vraies données
                                Text(country.name)
                                        .font(.headline)
                                Text(country.capital)
                                        .font(.subheadline)
                                        .foregroundColor(.secondary)
                        }
                        
                        Spacer()
                        
                        HStack(spacing: 2) {
                                // On affiche la vraie note
                                Text(String(country.rate))
                                Image(systemName: "star.fill")
                        }
                        .foregroundColor(.orange)
                }
                .padding(.vertical, 8)
        }
}

#Preview {
        // Pour que la prévisualisation fonctionne, on doit lui donner un exemple de pays.
        let sampleCountry = Country(name: "France", capital: "Paris", description: "", rate: 5, pictureName: "Logo", coordinates: Coordinates(latitude: 0, longitude: 0))
        CountryRowView(country: sampleCountry)
}
