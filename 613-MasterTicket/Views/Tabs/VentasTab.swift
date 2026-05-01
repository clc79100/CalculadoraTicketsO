//
//  VentasTab.swift
//  613-MasterTicket
//
//  Created by LIC-N2 on 23/04/26.
//

import SwiftUI
import SwiftData

struct VentasTab: View {
    //Llamamos a una consulta de la Base de datos
    @Query private var listaVentas: [Venta]
    var body: some View {
        VStack{
            List{
                ForEach(listaVentas){ venta in
                    VStack( alignment: .leading){
                        Text(venta.mombreCliente)
                            .font(.headline)
                        Text("Boletos: \(venta.cantidad)")
                            .font(.subheadline)
                        Text(venta.fecha, style: .date)
                            .font(.caption)
                            .foregroundColor(.gray)
                    }
                }
            }
        }
    }
}

#Preview {
    VentasTab()
}
