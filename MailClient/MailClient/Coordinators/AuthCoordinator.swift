//
//  AuthCoordinator.swift
//  MailClient
//
//  Created by jk on 8/2/25.
//

import Foundation
import SwiftUI

enum AuthRoute : Hashable {
    case register
}

final class AuthCoordinator: ObservableObject {
    unowned let parent: AppCoordinator
    @Published var path = NavigationPath()
    
    var pathBinding: Binding<NavigationPath> {
        Binding(get: { self.path }, set: { self.path = $0 })
    }
    
    init(parent: AppCoordinator) {
        self.parent = parent
    }
    
    func loginView() -> some View {
        let viewModel = LoginViewModel(coordinator: self)
        return LoginView(loginVM: viewModel)
    }
    
    func registerView() -> some View {
        
        return RegistrationView()
    }
    
    func showRegister() {
        path.append(AuthRoute.register)
    }
    
    func completeLogin() {
        parent.didLogin()
    }
    
    var rootView : some View {
        NavigationStack(path: pathBinding) {
            loginView()
                .environmentObject(self)
                .navigationDestination(for: AuthRoute.self) { route in
                    switch route {
                    case .register:
                        self.registerView()
                    }
                }
        }
    }
}
