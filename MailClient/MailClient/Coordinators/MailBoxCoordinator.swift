//
//  MailBoxCoordinator.swift
//  MailClient
//
//  Created by jk on 8/2/25.
//

import Foundation
import SwiftUI

enum MailBoxRoute: Hashable {
    case inbox
}

final class MailBoxCoordinator: ObservableObject {
    unowned let parent: AppCoordinator
    @Published var path = NavigationPath()
    
    var pathBinding: Binding<NavigationPath> {
        Binding(get: { self.path }, set: { self.path = $0 })
    }

    init(parent: AppCoordinator) {
        self.parent = parent
    }

    func mailBoxView() -> some View {
        let mailBoxVM = MailBoxViewModel(coordinator: self)
        return MailBoxView(mailBoxVM: mailBoxVM)
    }
    
    var rootView: some View {
        NavigationStack(path: pathBinding) {
            mailBoxView()
                .environmentObject(self)
                .navigationDestination(for: MailBoxRoute.self) { route in
                    switch route {
                    case .inbox:
                        InboxView()
                    }
                }
        }
    }

    func showInbox(email: String) {
        path.append(MailBoxRoute.inbox)
    }


    func logout() {
        parent.didLogOut()
    }
}
