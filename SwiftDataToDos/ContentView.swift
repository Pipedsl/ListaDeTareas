//
//  ContentView.swift
//  SwiftDataToDos
//
//  Created by Felipe Navarrete Navarrete on 26-09-25.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @Query(sort: \Tarea.nombre) var tareas: [Tarea]
    
    @Environment(\.modelContext) var context
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(tareas) {tarea in
                    Button{
                        tarea.completada.toggle()
                    } label: {
                        HStack{
                            Text(tarea.nombre)
                                .foregroundStyle(.primary)
                            Spacer()
                            if tarea.completada {
                                Image( systemName: "checkmark.circle.fill")
                                    .foregroundStyle(.green)
                            }
                        }
                    }
                }
                .onDelete(perform: eliminarTarea)
                
            }
            .navigationTitle("Mis Tareas")
            .toolbar {
                Button("Agregar Tarea", systemImage: "plus.circle.fill"){
                    agregarNuevaTarea()
                }
            }
        }
        
    }
    func agregarNuevaTarea() {
        let nuevaTarea = Tarea(nombre: "Nueva Tarea \(tareas.count + 1)", completada: false)
        
        context.insert(nuevaTarea)
        
    }
    
    func eliminarTarea(offsets: IndexSet){
        for index in offsets {
            let tareaAEliminar = tareas[index]
            context.delete(tareaAEliminar)
        }
    }
}



#Preview {
    ContentView()
        .modelContainer(for: Tarea.self)
}
