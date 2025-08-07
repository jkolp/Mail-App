//
//  MailClientApp.swift
//  MailClient
//
//  Created by jk on 7/31/25.
//

import SwiftUI

@main
struct MailClientApp: App {
    @StateObject var appCoordinator = AppCoordinator()
    
    var body: some Scene {
        WindowGroup {
            // .childCoordinator returns AnyView
            appCoordinator.childCoordinator
                .environmentObject(appCoordinator)
        }
    }
}
