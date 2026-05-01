//
//  CuentaTab.swift
//  613-MasterTicket
//
//  Created by LIC-N2 on 30/04/26.
//

import SwiftUI
import SwiftData

struct CuentaTab: View {
    @Environment(\.modelContext) private var context
    @Query private var usuarios: [Usuario]
    @FocusState private var tecladoActivo: Bool
    
    @State private var nombre: String = ""
    @State private var primerApellido: String = ""
    @State private var segundoApellido: String = ""
    @State private var username: String = ""
    @State private var registerValido : Bool = false
    @State private var mostrarError : Bool = false
    @State private var mostrarCorrecto : Bool = false
    @State private var mostrarUsuarioNull : Bool = false
    
    @AppStorage("id") var idKey : String = ""
    
    private var usuarioActual: Usuario? {
            guard let uuid = UUID(uuidString: idKey) else { return nil }
            return usuarios.first { $0.id == uuid }
        }
    
    var body: some View {
        VStack ( spacing: 20){
            
            if mostrarUsuarioNull {
                Text("Usuario no encontrado!!")
                    .foregroundColor(.green)
                    .font(.largeTitle)
            }
            
            Image(systemName: "person.crop.circle")
                .foregroundColor(.black)
                .font(.system(size: 80))
            
            VStack(alignment: .leading, spacing: 10){
                Text("Nombre: ").bold()
                TextField("Nombre", text: $nombre)
                    .textFieldStyle(.roundedBorder)
                
                Text("Primer Apellido").bold()
                TextField("Primer Apellido", text: $primerApellido)
                    .textFieldStyle(.roundedBorder)
                
                Text("Segundo Apellido").bold()
                TextField("Segundo Apellido", text: $segundoApellido)
                    .textFieldStyle(.roundedBorder)
                    
                Text("Usuario").bold()
                TextField("Usuario", text: $username)
                    .textFieldStyle(.roundedBorder)
            }
            Button("Guardar Cambios"){
                modificarCuenta()
            }.buttonStyle(.borderedProminent)
            
            if mostrarError {
                Text("Algún campo esta vacio")
                    .foregroundColor(.red)
            }
            if mostrarCorrecto {
                Text("Se guardo correctamente")
                    .foregroundColor(.green)
            }
        }
        .padding()
        .onAppear {
            guard let usuario = usuarioActual else {
                mostrarUsuarioNull = true
                return
            }
            rellenarCampos(usuario: usuario)
        }
    }
    
    func modificarCuenta() {
        mostrarError = false
        mostrarCorrecto = false
        mostrarUsuarioNull = false

        guard let usuario = usuarioActual else {
                mostrarUsuarioNull = true
                return
            }

        guard !nombre.isEmpty, !username.isEmpty,
                  !primerApellido.isEmpty, !segundoApellido.isEmpty else {
                mostrarError = true
                return
            }

        usuario.nombre = nombre
        usuario.primerApellido = primerApellido
        usuario.segundoApellido = segundoApellido
        usuario.username = username

        try? context.save()
        mostrarCorrecto = true
        tecladoActivo = false
    }
    
    func limiparCampos(){
        nombre = ""
        primerApellido = ""
        segundoApellido = ""
        username = ""
    }
    
    func buscarPorId(id: UUID) -> Usuario? {
        let descriptor = FetchDescriptor<Usuario>(
            predicate: #Predicate { $0.id == id }
        )
        return try? context.fetch(descriptor).first
    }
    
    func rellenarCampos (usuario: Usuario){
        nombre = usuario.nombre
        primerApellido = usuario.primerApellido
        segundoApellido = usuario.segundoApellido
        username = usuario.username
    }
}

#Preview {
    //CuentaTab()
}
