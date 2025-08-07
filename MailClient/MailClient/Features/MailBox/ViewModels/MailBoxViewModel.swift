//
//  MailBoxViewModel.swift
//  MailClient
//
//  Created by jk on 8/2/25.
//

import Foundation

class MailBoxViewModel : ObservableObject {
    
    private weak var coordinator : MailBoxCoordinator?
    
    init(coordinator: MailBoxCoordinator?) {
        self.coordinator = coordinator
    }
    
    func didLogout() {
        coordinator?.logout()
    }
}
