//
//  CountryTitleView.swift
//  TravelVista
//
//  Created by Perez William on 19/08/2025.
//

import SwiftUI

struct CountryTitleView: View {
        
        //MARK: Properties
        //La vue déclare les données dont elle a besoin pour travailler
        let countryName: String
        let capitalName: String 
        
        //MARK: Body
        var body: some View {
                ZStack {
                        Color.black.ignoresSafeArea()
                        VStack(alignment: .center, spacing: 4) {
                                Text(countryName)
                                        .font(.system(size: 28, weight: .bold))
                                        .foregroundColor(.purple)
                                Text(capitalName)
                                        .font(.system(size: 18, weight: .medium))
                                        .foregroundColor(.yellow)
                        }
                }
        }
}

#Preview {
        CountryTitleView(countryName: "Cuba", capitalName: "La Havane")
}
