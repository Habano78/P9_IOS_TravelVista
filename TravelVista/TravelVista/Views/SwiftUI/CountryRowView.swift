//
//  CountryRowView.swift
//  TravelVista
//
//  Created by Perez William on 20/08/2025.
//

import SwiftUI

struct CountryRowView: View {
        var body: some View {
            HStack(spacing: 16) { // spacing: 16 pour ajouter de l'espace entre les éléments
                Image(systemName: "globe.europe.africa.fill")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 40, height: 40)
                    .foregroundColor(.secondary)
                
                VStack(alignment: .leading) {
                    Text("Nom du pays (Toto)")
                        .font(.headline)
                    Text("Capitale (Lorem Ipsum)")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                
                Spacer()
                
                HStack(spacing: 2) {
                    Text("4")
                    Image(systemName: "star.fill")
                }
                .foregroundColor(.orange)
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 8) // Ajoute 8 points d'espace en haut et en bas de la cellule
        }
}

#Preview {
    CountryRowView()
}
