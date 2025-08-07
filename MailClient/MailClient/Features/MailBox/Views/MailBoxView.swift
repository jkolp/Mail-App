//
//  MailBoxView.swift
//  MailClient
//
//  Created by jk on 8/2/25.
//

import SwiftUI

struct MailBoxView: View {
    
    @ObservedObject var mailBoxVM : MailBoxViewModel
    
    var body: some View {
        Text("MailBoxView")
        Button("Logout") {
            mailBoxVM.didLogout()
        }
    }
}


//#Preview {
//    MailBoxView()
//}
