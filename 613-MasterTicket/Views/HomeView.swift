//
//  HomeView.swift
//  613-MasterTicket
//
//  Created by LIC-N2 on 16/04/26.
//

import SwiftUI

struct HomeView: View {
    var body: some View {
        TabView{
            InicioTab()
                .tabItem{
                    Label("Inicio", systemImage: "house")
                }
            BoletosTab()
                .tabItem{
                    Label("Boletos", systemImage: "ticket")
                }
            VentasTab()
                .tabItem{
                    Label("Ventas", systemImage: "list.bullet")
                    
                }
            
            CuentaTab()
                .tabItem{
                    Label("Cuenta", systemImage: "person.fill")
                }
        }
    }
}

#Preview {
 //   HomeView()
}
