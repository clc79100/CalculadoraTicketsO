//
//  Venta.swift
//  613-MasterTicket
//
//  Created by LIC-N2 on 23/04/26.
//

import Foundation
import SwiftData

@Model
class Venta{
    var id: UUID
    var mombreCliente: String
    var cantidad: Int
    var fecha: Date
    
    init(mombreCliente: String, cantidad: Int, fecha: Date) {
        self.id = UUID()
        self.mombreCliente = mombreCliente
        self.cantidad = cantidad
        self.fecha = fecha
    }
}
