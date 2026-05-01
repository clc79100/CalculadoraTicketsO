//
//  BoletosTab.swift
//  613-MasterTicket
//
//  Created by LIC-N2 on 23/04/26.
//

import SwiftUI
import SwiftData

struct BoletosTab: View {
    @Environment(\.modelContext) private var context
    @State private var nombreCliente: String = ""
    @State private var cantidad: Int = 1
    var body: some View {
        VStack(spacing: 5){
            Text("Venta de Boletos")
                .font(.largeTitle)
                .bold()
                .padding()
            
            TextField("Nombre del cliente", text: $nombreCliente)
                .textFieldStyle(.roundedBorder)
            
            Stepper("Cantidad: \(cantidad)", value: $cantidad, in: 1...10)
                .padding()
            Button("Registrar Compra"){
                //Logica para guardar la compra
                guardarVenta()
            }
            .buttonStyle(.borderedProminent)
            
            Spacer()
        }
    }
    
    func guardarVenta(){
        let nuevaVenta = Venta(
            mombreCliente: nombreCliente,
            cantidad: cantidad,
            fecha: Date()
        )
        context.insert(nuevaVenta)
        nombreCliente = ""
        cantidad = 1
    }
}

#Preview {
    BoletosTab()
}
