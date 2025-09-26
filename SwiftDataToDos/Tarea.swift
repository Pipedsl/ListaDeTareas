//
//  Tarea.swift
//  SwiftDataToDos
//
//  Created by Felipe Navarrete Navarrete on 26-09-25.
//

import Foundation
import SwiftData

@Model
final class Tarea {
    var nombre: String
    var completada: Bool
    
    init(nombre: String = "", completada: Bool = false) {
        self.nombre = nombre
        self.completada = completada
    }
}
