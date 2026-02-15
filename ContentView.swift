//
//  ContentView.swift
//  RFC
//
//  Created by Adrián Nieto on 21/01/26.
//

import SwiftUI

func generarRFCBase(nombre: String, paterno: String, materno: String, fecha: Date) -> String {
    let p = paterno.uppercased().trimmingCharacters(in: .whitespaces)
    let m = materno.uppercased().trimmingCharacters(in: .whitespaces)
    let n = nombre.uppercased().trimmingCharacters(in: .whitespaces)
    
    let letra1 = p.prefix(1)
    
    let vocales = "AEIOU"
    let primeraVocal = p.dropFirst().first(where: { vocales.contains($0) }) ?? "X"
    
    let letra3 = m.prefix(1)
    let letra4 = n.prefix(1)
    
    let formatter = DateFormatter()
    formatter.dateFormat = "yyMMdd"
    let fechaString = formatter.string(from: fecha)
    
    return "\(letra1)\(primeraVocal)\(letra3)\(letra4)\(fechaString)"
}

struct ContentView: View {
    @State private var nombre: String = ""
    @State private var paterno: String = ""
    @State private var materno: String = ""
    @State private var fechaNacimiento = Date()
    @State private var rfcGenerado: String = ""

    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Datos Personales")) {
                    TextField("Nombre", text: $nombre)
                    TextField("Apellido Paterno", text: $paterno)
                    TextField("Apellido Materno", text: $materno)
                    DatePicker("Fecha de nacimiento", selection: $fechaNacimiento, displayedComponents: .date)
                }
                
                Section {
                    Button(action: {
                        rfcGenerado = generarRFCBase(nombre: nombre, paterno: paterno, materno: materno, fecha: fechaNacimiento)
                    }) {
                        Text("Calcular RFC")
                            .frame(maxWidth: .infinity, alignment: .center)
                            .foregroundColor(.blue)
                            .bold()
                    }
                }
                
                if !rfcGenerado.isEmpty {
                    Section(header: Text("Resultado")) {
                        Text(rfcGenerado)
                            .font(.largeTitle)
                            .fontWeight(.black)
                            .foregroundColor(.primary)
                            .frame(maxWidth: .infinity, alignment: .center)
                    }
                }
            }
            .navigationTitle("Generador RFC")
        }
    }
}

#Preview {
    ContentView()
}
