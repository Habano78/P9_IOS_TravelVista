//
//  CountryTitleView.swift
//  TravelVista
//
//  Created by Perez William on 19/08/2025.
//

import SwiftUI

struct TitleViewSwiftUI: View {
        
        //MARK: Properties
        //La vue déclare les données dont elle a besoin pour travailler
        let countryName: String
        let capitalName: String
        let rate: Int
        
        //MARK: Body
        var body: some View {
                HStack {
                        VStack(alignment: .center, spacing: 4) {
                                Text(countryName)
                                        .font(.system(size: 28, weight: .bold))
                                        .foregroundColor(.purple)
                                Text(capitalName)
                                        .font(.system(size: 18, weight: .medium))
                                        .foregroundColor(.yellow)
                        }
                        Spacer() ///poussr les étoiles vers la droite
                        HStack { ///place les étoiles en ligne
                                ForEach(0..<5){ index in
                                        Image(systemName: index < rate ? "star.fill" : "star")
                                                .foregroundColor(.orange)
                                }
                        }
                }
                .padding()
                .background(Color(.systemBackground)) /// Fond blanc ou noir selon le mode
                .cornerRadius(12)
                .padding(.horizontal)
        }
}

#Preview {
        TitleViewSwiftUI(countryName: "Cuba", capitalName: "La Havane", rate: 3)
}
