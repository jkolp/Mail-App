/*
 AppCoordinator.swift
 
 ### What's included :
 - AppRoute : Represents all the root-level navigation destinations in the app.
 - Coordinator : Using AppRoute, decides what flow to launch.
 
 ### Description
 - Decides what flow to launch.
 - If the user is logged in, launch MailBoxView, else LoginView
 */


import Foundation
import SwiftUI

enum AppRoute: Hashable {
    case login
    case registration
    case mailbox
}

final class AppCoordinator: ObservableObject {
    
    @Published var isAuthenticated: Bool = false
    @Published var childCoordinator: AnyView?
    
    @AppStorage("isLoggedIn") private var storedLogin = false
    
    init() {
        isAuthenticated = storedLogin
        launch()
    }
    
    func launch() {
        // Decide which view to display on launch
        if isAuthenticated {
            let mailBoxCoordinator = MailBoxCoordinator(parent: self)
            childCoordinator = AnyView(mailBoxCoordinator.rootView)
        } else {
            let authCoordinator = AuthCoordinator(parent: self)
            childCoordinator = AnyView(authCoordinator.rootView)
        }
    }
    
    func didLogin() {
        isAuthenticated = true
        storedLogin = true
        launch()
    }
    
    func didLogOut() {
        isAuthenticated = false
        storedLogin = false
        launch()
    }
}
