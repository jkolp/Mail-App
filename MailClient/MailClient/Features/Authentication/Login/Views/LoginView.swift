//
//  LoginView.swift
//  MailClient
//
//  Created by jk on 8/2/25.
//

import SwiftUI

struct LoginView : View {
    @ObservedObject var loginVM : LoginViewModel
    
    var body: some View {
        Text("LoginView")
        
        Button("Go To Mailbox") {
            loginVM.loginTapped()
        }
    }
}

//#Preview {
//    LoginView()
//}
