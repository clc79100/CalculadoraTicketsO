//
//  _13_MasterTicketApp.swift
//  613-MasterTicket
//
//  Created by LIC-N2 on 16/04/26.
//

import SwiftUI
import SwiftData

@main
struct _13_MasterTicketApp: App {
    var body: some Scene {
        WindowGroup {
            LoginView()
        }.modelContainer(for: [Venta.self,Usuario.self])
    }
}
