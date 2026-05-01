//
//  Usuario.swift
//  613-MasterTicket
//
//  Created by LIC-N2 on 23/04/26.
//

import Foundation
import SwiftData

@Model
class Usuario {
    var id: UUID
    var nombre: String
    var primerApellido: String
    var segundoApellido: String
    var username: String
    var password: String
    
    init(nombre: String, primerApellido: String, segundoApellido: String, username: String, password: String) {
        self.id = UUID()
        self.nombre = nombre
        self.primerApellido = primerApellido
        self.segundoApellido = segundoApellido
        self.username = username
        self.password = password
    }
}
