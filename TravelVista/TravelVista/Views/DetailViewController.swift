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
    @IBOutlet weak var descriptionTextView: UITextView!
    @IBOutlet weak var mapView: MKMapView!
    @IBOutlet weak var mapButton: UIButton!
    @IBOutlet weak var imageView: UIImageView!
    @IBOutlet weak var embedMapView: UIView!
    @IBOutlet weak var rateView: UIView!
    
     /*// 1. lignes supp après les avoir enlevés du StoryBoard
      @IBOutlet weak var countryNameLabel: UILabel!
      @IBOutlet weak var capitalNameLabel: UILabel!
      @IBOutlet weak var titleView: UIView! */
        
    var country: Country?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.setCustomDesign()

            if let country = self.country {
                        self.setUpData(country: country)
                        // 2. Appelle à la nouvelle fonction pour configurer la vue SwiftUI
                        self.setupSwiftUITitleView(for: country)
                    }
    }
    
        // 3. Ajout de la nouvelle fonction pour contenir la logique d'intégration
            private func setupSwiftUITitleView(for country: Country) {
                let titleSwiftUIView = CountryTitleView(countryName: country.name, capitalName: country.capital)
                /// Crée le contrôleur qui va héberger notre vue SwiftUI
                let hostingController = UIHostingController(rootView: titleSwiftUIView)
                /// Intègre le hostingController dans la hiérarchie des view controllers
                addChild(hostingController)
                view.addSubview(hostingController.view)
                hostingController.didMove(toParent: self)
                /// Configure les contraintes Auto Layout pour positionner la vue
                hostingController.view.translatesAutoresizingMaskIntoConstraints = false
                NSLayoutConstraint.activate([
                    /// Positionne la vue en haut, collée à la zone de sécurité
                    hostingController.view.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
                    /// Étire la vue sur toute la largeur
                    hostingController.view.leadingAnchor.constraint(equalTo: view.leadingAnchor),
                    hostingController.view.trailingAnchor.constraint(equalTo: view.trailingAnchor)
                ])
            }
    private func setUpData(country: Country) {
        self.title = country.name
        
       /*Supprimés
        self.countryNameLabel.text = country.name
        self.capitalNameLabel.text = country.capital*/
            
        self.imageView.image = UIImage(named: country.pictureName )
        self.descriptionTextView.text = country.description
        
        self.setRateStars(rate: country.rate)
        self.setMapLocation(lat: self.country?.coordinates.latitude ?? 28.394857,
                            long: self.country?.coordinates.longitude ?? 84.124008)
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
    
    // Cette fonction est appelée lorsque la carte est cliquée
    // Elle permet d'afficher un nouvel écran qui contient une carte
    @IBAction func showMap(_ sender: Any) {
        let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)
        let nextViewController: MapViewController = storyBoard.instantiateViewController(withIdentifier: "MapViewController") as! MapViewController
        nextViewController.setUpData(capitalName: self.country?.capital, lat: self.country?.coordinates.latitude ?? 28.394857, long: self.country?.coordinates.longitude ?? 84.124008)
        self.navigationController?.pushViewController(nextViewController, animated: true)
    }
}
