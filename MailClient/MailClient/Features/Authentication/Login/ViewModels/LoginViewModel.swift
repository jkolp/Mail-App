//
//  LoginViewModel.swift
//  MailClient
//
//  Created by jk on 8/2/25.
//

import Foundation

class LoginViewModel : ObservableObject {
    
    private weak var coordinator: AuthCoordinator?
    
    init(coordinator: AuthCoordinator?) {
        self.coordinator = coordinator
    }
    
    func loginTapped() {
        coordinator?.parent.didLogin()
    }
}
