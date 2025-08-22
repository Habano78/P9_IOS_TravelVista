//
//  CountryRowView.swift
//  TravelVista
//
//  Created by Perez William on 20/08/2025.
//

// CountryRowView.swift
import SwiftUI

struct CountryRowView: View {
        //MARK: Properties
        let country: Country
        
        //MARK: Body
        var body: some View {
                HStack(spacing: 16) {
                        
                        Image(country.pictureName)
                                .resizable()
                                .scaledToFit()
                                .frame(width: 40, height: 40)
                                .clipShape(Circle()) // Pour un look plus sympa
                        
                        VStack(alignment: .leading) {
                                Text(country.name)
                                        .font(.headline)
                                Text(country.capital)
                                        .font(.subheadline)
                                        .foregroundColor(.secondary)
                        }
                        
                        Spacer()
                        
                        HStack(spacing: 2) {
                                Text(String(country.rate))
                                Image(systemName: "star.fill")
                        }
                        .foregroundColor(.orange)
                }
                .padding(.vertical, 8)
        }
}

#Preview {
        let sampleCountry = Country(name: "France", capital: "Paris", description: "", rate: 5, pictureName: "Logo", coordinates: Coordinates(latitude: 0, longitude: 0))
        CountryRowView(country: sampleCountry)
}
