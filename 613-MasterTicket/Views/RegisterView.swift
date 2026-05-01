//
//  RegistroView.swift
//  613-MasterTicket
//
//  Created by LIC-N2 on 23/04/26.
//

import SwiftUI
import SwiftData

struct RegistroView: View {
    @Environment(\.modelContext) private var context
    @Query private var usuarios: [Usuario]
    
    @AppStorage("id") var idKey : String = ""
    @State private var nombre: String = ""
    @State private var primerApellido: String = ""
    @State private var segundoApellido: String = ""
    @State private var username: String = ""
    @State private var password: String = ""
    @State private var confirmPassword: String = ""
    @State private var registerValido : Bool = false
    @State private var mostrarError : Bool = false
    @State private var mostrarCorrecto : Bool = false
    var body: some View {
        ZStack {
            VStack (spacing: 20){
                
                Text("Iniciar Sesión")
                    .font(.title)
                    .bold()
                
                Divider().padding(.horizontal)
                
                TextField("Nombre", text: $nombre)
                    .textFieldStyle(.roundedBorder)
                
                TextField("Primer Apellido", text: $primerApellido)
                    .textFieldStyle(.roundedBorder)
                
                TextField("Segundo Apellido", text: $segundoApellido)
                    .textFieldStyle(.roundedBorder)
                    
                TextField("Usuario", text: $username)
                    .textFieldStyle(.roundedBorder)
                
                SecureField("Contraseña", text: $password)
                    .textFieldStyle(.roundedBorder)
                    .textInputAutocapitalization(.never)
                
                SecureField("Nueva Contraseña", text: $confirmPassword)
                    .textFieldStyle(.roundedBorder)
                    .textInputAutocapitalization(.never)
                
                Button("Registrate"){
                    guardarUsuario()
                }.buttonStyle(.borderedProminent)
                
                if mostrarError {
                    Text("No coinciden las contraseñas")
                        .foregroundColor(.red)
                }
                if mostrarCorrecto {
                    Text("Las contraseñas coinciden")
                        .foregroundColor(.green)
                }
            }.padding()
        }
    }
    
    func guardarUsuario(){
        mostrarError = false
        mostrarCorrecto = false
        if (confirmPassword == password){
            let usuario = Usuario(
                nombre: nombre,
                primerApellido: primerApellido,
                segundoApellido: segundoApellido,
                username: username,
                password: password
            )
            print(usuario.username, usuario.password)
            context.insert(usuario)
            
            print(usuarios)
            
            nombre = ""
            primerApellido = ""
            segundoApellido = ""
            username = ""
            password = ""
            confirmPassword = ""
            mostrarCorrecto = true
        } else {
            mostrarError = true
        }
    }
    
    func validarRegister(){
        if password == confirmPassword {
            print("las contraseñas coinciden")
            registerValido = true
            mostrarError = false
        } else {
            print("las contraseñas no coinciden")
            registerValido = false
            mostrarError = true
        }
    }
}

#Preview {
    RegistroView()
}
