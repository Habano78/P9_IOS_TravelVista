//
//  DetailViewControllerRepresentable.swift
//  TravelVista
//
//  Created by Perez William on 21/08/2025.
//

import SwiftUI
import UIKit

struct DetailViewControllerRepresentable: UIViewControllerRepresentable {
        
        // La vue a besoin de savoir quel pays afficher
        let country: Country
        
        // Cette fonction crée l'instance du UIViewController
        func makeUIViewController(context: Context) -> DetailViewController {
                // On récupère le Storyboard
                let storyboard = UIStoryboard(name: "Main", bundle: nil)
                
                // On instancie le DetailViewController depuis le Storyboard
                guard let detailVC = storyboard.instantiateViewController(withIdentifier: "DetailViewController") as? DetailViewController else {
                        // Si ça échoue, on retourne un écran vide pour éviter un crash
                        return DetailViewController()
                }
                
                // On lui passe les données
                detailVC.country = self.country
                
                // On retourne le contrôleur prêt à être affiché
                return detailVC
        }
        
        // Cette fonction est utilisée pour mettre à jour le UIViewController si les données changent.
        func updateUIViewController(_ uiViewController: DetailViewController, context: Context) {
        }
}
