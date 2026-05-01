//
//  LoginView.swift
//  613-MasterTicket
//
//  Created by LIC-N2 on 16/04/26.
//

import SwiftUI
import SwiftData

struct LoginView: View {
    @Query private var usuarios: [Usuario]
    
    @State private var username: String = ""
    @State private var password: String = ""
    @State private var loginValido : Bool = false
    @State private var mostrarError : Bool = false
    @State private var registro: Bool = false
    
    @AppStorage("id") var idKey : String = ""
    @AppStorage("nombre") var nombrekey : String = ""
    @AppStorage("username") var usernamekey : String = ""
    @AppStorage("primerApellido") var primerApellidokey : String = ""
    @AppStorage("segundoApellido") var segundoApellidokey : String = ""
    
    @State private var usuarioLogueado: Usuario?
    
    var body: some View {
        if loginValido {
            HomeView()
        } else {
            ZStack{
                LinearGradient(colors: [Color.purple, Color.blue], startPoint: .topLeading, endPoint: .bottomTrailing)
                    .ignoresSafeArea()
                VStack(spacing: 20){
                    Text("Iniciar Sesión")
                        .font(.title)
                        .bold()
                    
                    Divider().padding(.horizontal)
                    
                    TextField("Usuario", text: $username)
                        .textFieldStyle(.roundedBorder)
                    
                    SecureField("Contraseña", text: $password)
                        .textFieldStyle(.roundedBorder)
                    
                    Button("Login"){
                        validarLogin()
                    }.buttonStyle(.borderedProminent)
                    
                    if mostrarError {
                        Text("Credenciales incorrectas")
                            .foregroundColor(.red)
                    }
                    Text("No tienes cuenta?")
                    Button("Registrate Aquí"){
                        registro = true
                    }
                }
                .padding()
                .background(Color.white)
                .cornerRadius(10)
                .shadow(radius: 5)
                .padding()
            }.sheet(isPresented: $registro){
                NavigationStack{
                    RegistroView()
                        .navigationTitle("Registro")
                        .navigationBarTitleDisplayMode(.inline)
                        .toolbar {
                            ToolbarItem(placement: .topBarLeading){
                                Button("Cerrar"){
                                    registro = false
                                }
                            }
                        }
                }
            }
        }
    }
    
    func validarLogin() {
        print(usuarios)
        print(username, password)
        if let user = usuarios.first(where: {
            $0.username == username && $0.password == password
        }) {
            print("Credenciales correctas")
            usuarioLogueado = user
            loginValido = true
            mostrarError = false
            usernamekey = user.username
            nombrekey = user.nombre
            primerApellidokey = user.primerApellido
            segundoApellidokey = user.segundoApellido
            idKey = user.id.uuidString
        } else {
            print("Credenciales incorrectas")
            loginValido = false
            mostrarError = true
        }
    }
}

#Preview {
    LoginView()
}
