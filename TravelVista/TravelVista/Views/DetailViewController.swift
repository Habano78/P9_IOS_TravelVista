//
//  DetailViewController.swift
//  TravelVista
//
//  Created by Amandine Cousin on 18/12/2023.
//

import UIKit
import MapKit
import SwiftUI

class DetailViewController: UIViewController, MKMapViewDelegate {
        
        //MARK: Properties
        @IBOutlet weak var descriptionTextView: UITextView!
        @IBOutlet weak var mapView: MKMapView!
        @IBOutlet weak var mapButton: UIButton!
        @IBOutlet weak var imageView: UIImageView!
        @IBOutlet weak var embedMapView: UIView!
        
        var country: Country?
        
        
        //MARK: Methods
        override func viewDidLoad() {
                super.viewDidLoad() /// appel de la fonction de base
                self.setCustomDesign() /// design de base
                
                if let country = self.country {
                        self.setUpData(country: country)/// On utilise les données du pays pour remplir les éléments UIKit (image, texte, etc.).
                        self.setupSwiftUITitleView(for: country)///Appel à notre fonc pour utiliser nos données pour créer et afficher notre nouvelle vue SwiftUI.
                }
        }
        
        private func setUpData(country: Country) {
                self.title = country.name
                
                self.imageView.image = UIImage(named: country.pictureName )
                self.descriptionTextView.text = country.description
                
                
                self.setMapLocation(lat: self.country?.coordinates.latitude ?? 28.394857,
                                    long: self.country?.coordinates.longitude ?? 84.124008)
        }
        
        // Ajout de la nouvelle fonction pour contenir la logique d'intégration
        private func setupSwiftUITitleView(for country: Country) {
                /// Instance de la vue SwiftUI
                let titleSwiftUIView = TitleViewSwiftUI(countryName: country.name, capitalName: country.capital, rate: country.rate)
                /// On l'enveloppe dans un UIHostingController. C'est le pont
                let hostingController = UIHostingController(rootView: titleSwiftUIView)
                // 3. On ajoute ce contrôleur (et sa vue) à notre écran UIKit, comme on le ferait avec n'importe quel autre composant UIKit.
                addChild(hostingController)
                view.addSubview(hostingController.view)
                hostingController.didMove(toParent: self)
                
                hostingController.view.translatesAutoresizingMaskIntoConstraints = false
                
                NSLayoutConstraint.activate([ ///def des contraintes Auto Layout pour la vue
                        hostingController.view.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
                        hostingController.view.leadingAnchor.constraint(equalTo: view.leadingAnchor),
                        hostingController.view.trailingAnchor.constraint(equalTo: view.trailingAnchor),
                        ///Contrainte pour le texte descriptif
                        descriptionTextView.topAnchor.constraint(equalTo: hostingController.view.bottomAnchor, constant: 16)
                                            ])
        }
        private func setCustomDesign() {
                self.mapView.layer.cornerRadius = self.mapView.frame.size.width / 2
                self.embedMapView.layer.cornerRadius = self.embedMapView.frame.size.width / 2
                self.mapButton.layer.cornerRadius = self.mapButton.frame.size.width / 2
                
                self.mapView.layer.borderColor = UIColor(named: "CustomSand")?.cgColor
                self.mapView.layer.borderWidth = 2
        }
        
        private func setMapLocation(lat: Double, long: Double) {
                let initialLocation = CLLocationCoordinate2D(latitude: lat, longitude: long)
                let span = MKCoordinateSpan(latitudeDelta: 10, longitudeDelta: 10)
                let region = MKCoordinateRegion(center: initialLocation, span: span)
                self.mapView.setRegion(region, animated: true)
                self.mapView.delegate = self
        }
        
        
        
        // Cette fonction est appelée lorsque la carte est cliquée
        // Elle permet d'afficher un nouvel écran qui contient une carte
        @IBAction func showMap(_ sender: Any) {
                let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)
                let nextViewController: MapViewController = storyBoard.instantiateViewController(withIdentifier: "MapViewController") as! MapViewController
                nextViewController.setUpData(capitalName: self.country?.capital, lat: self.country?.coordinates.latitude ?? 28.394857, long: self.country?.coordinates.longitude ?? 84.124008)
                self.navigationController?.pushViewController(nextViewController, animated: true)
        }
}

/*// 1. lignes supp après les avoir enlevés du StoryBoard
 @IBOutlet weak var countryNameLabel: UILabel!
 @IBOutlet weak var capitalNameLabel: UILabel!
 @IBOutlet weak var titleView: UIView!
 @IBOutlet weak var rateView: UIView!
 */

/*Supprimés :
 
 self.countryNameLabel.text = country.name
 self.capitalNameLabel.text = country.capital
 self.setRateStars(rate: country.rate)
 
 private func setRateStars(rate: Int) {
 var lastRightAnchor = self.rateView.rightAnchor
 for _ in 0..<rate {
 let starView = UIImageView(image: UIImage(systemName: "star.fill"))
 self.rateView.addSubview(starView)
 
 starView.translatesAutoresizingMaskIntoConstraints = false
 starView.widthAnchor.constraint(equalToConstant: 19).isActive = true
 starView.heightAnchor.constraint(equalToConstant: 19).isActive = true
 starView.centerYAnchor.constraint(equalTo: self.rateView.centerYAnchor).isActive = true
 starView.rightAnchor.constraint(equalTo: lastRightAnchor).isActive = true
 lastRightAnchor = starView.leftAnchor
 }
 }
 
 */
