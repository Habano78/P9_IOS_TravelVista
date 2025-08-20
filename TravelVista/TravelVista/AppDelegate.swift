//
//  AppDelegate.swift
//  TravelVista
//
//  Created by Amandine Cousin on 13/12/2023.
//
// AppDelegate.swift
import UIKit
import SwiftUI // N'oublie pas d'importer SwiftUI

@UIApplicationMain
class AppDelegate: UIResponder, UIApplicationDelegate {
        
        var window: UIWindow?
        
        func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
                
                // 1. On crée notre vue SwiftUI que l'on veut afficher au démarrage
                let swiftUIView = ListView()
                
                // 2. On l'enveloppe dans un UIHostingController
                let hostingController = UIHostingController(rootView: swiftUIView)
                
                // 3. On crée une nouvelle fenêtre (window) pour notre application
                let window = UIWindow(frame: UIScreen.main.bounds)
                
                // 4. On définit notre hostingController comme le contrôleur racine de la fenêtre
                window.rootViewController = hostingController
                
                // 5. On assigne cette fenêtre à la propriété window de l'AppDelegate et on la rend visible
                self.window = window
                window.makeKeyAndVisible()
                
                return true
        }
}

