//
//  ContentView.swift
//  Biblioteca
//
//  Created by Alumno on 11/2/26.
//

import SwiftUI

struct ContentView: View {
    // Detecta la orientación del dispositivo (compact = horizontal en iPhone)
    @Environment(\.verticalSizeClass) var verticalSizeClass
    
    var body: some View {
        ZStack {
            Color.purple.edgesIgnoringSafeArea(.all)
            
            ScrollView {
                VStack(spacing: 20) {
                    Text("Libros Recomendados")
                        .font(.largeTitle)
                        .bold()
                        .foregroundColor(.white)
                        .padding(.top)
                    
                    // Definimos las columnas: 1 si es vertical, 2 si es horizontal
                    let columns = verticalSizeClass == .compact ? [GridItem(.flexible()), GridItem(.flexible())] : [GridItem(.flexible())]
                    
                    LazyVGrid(columns: columns, spacing: 20) {
                        
                        // Libro 1
                        HStack {
                            Image("libro 1")
                                .resizable()
                                .frame(width: 120, height: 130, alignment: .center)
                            VStack(alignment: .leading, spacing: 10) {
                                Text("Clean Architecture")
                                    .font(.largeTitle)
                                    // Cambia a verde en horizontal, azul en vertical
                                    .foregroundColor(verticalSizeClass == .compact ? .green : .blue)
                                Text("Autor: Robert C. Martin").bold()
                                Text("Año de publicación: 2017").italic()
                            }
                        }

                        // Libro 2
                        HStack {
                            Image("libro 2")
                                .resizable()
                                .frame(width: 120, height: 130, alignment: .center)
                            VStack(alignment: .leading, spacing: 10) {
                                Text("Clean Code")
                                    .font(.largeTitle)
                                    .foregroundColor(verticalSizeClass == .compact ? .green : .blue)
                                Text("Autor: Robert C. Martin").bold()
                                Text("Año de publicación: 2008").italic()
                            }
                        }

                        // Libro 3
                        HStack {
                            Image("libro 3")
                                .resizable()
                                .frame(width: 120, height: 130, alignment: .center)
                            VStack(alignment: .leading, spacing: 10) {
                                Text("Pragmatic Programmer")
                                    .font(.largeTitle)
                                    .foregroundColor(verticalSizeClass == .compact ? .green : .blue)
                                Text("Autor: Andrew Hunt").bold()
                                Text("Año de publicación: 1999").italic()
                            }
                        }

                        // Libro 4
                        HStack {
                            Image("libro 4")
                                .resizable()
                                .frame(width: 120, height: 130, alignment: .center)
                            VStack(alignment: .leading, spacing: 10) {
                                Text("Design Patterns")
                                    .font(.largeTitle)
                                    .foregroundColor(verticalSizeClass == .compact ? .green : .blue)
                                Text("Autor: Erich Gamma").bold()
                                Text("Año de publicación: 1994").italic()
                            }
                        }

                        // Libro 5
                        HStack {
                            Image("libro 5")
                                .resizable()
                                .frame(width: 120, height: 130, alignment: .center)
                            VStack(alignment: .leading, spacing: 10) {
                                Text("Refactoring")
                                    .font(.largeTitle)
                                    .foregroundColor(verticalSizeClass == .compact ? .green : .blue)
                                Text("Autor: Martin Fowler").bold()
                                Text("Año de publicación: 1999").italic()
                            }
                        }

                        // Libro 6
                        HStack {
                            Image("libro 6")
                                .resizable()
                                .frame(width: 120, height: 130, alignment: .center)
                            VStack(alignment: .leading, spacing: 10) {
                                Text("Code Complete")
                                    .font(.largeTitle)
                                    .foregroundColor(verticalSizeClass == .compact ? .green : .blue)
                                Text("Autor: Steve McConnell").bold()
                                Text("Año de publicación: 1993").italic()
                            }
                        }

                        // Libro 7
                        HStack {
                            Image("libro 7")
                                .resizable()
                                .frame(width: 120, height: 130, alignment: .center)
                            VStack(alignment: .leading, spacing: 10) {
                                Text("Mythical Man-Month")
                                    .font(.largeTitle)
                                    .foregroundColor(verticalSizeClass == .compact ? .green : .blue)
                                Text("Autor: Fred Brooks").bold()
                                Text("Año de publicación: 1975").italic()
                            }
                        }

                        // Libro 8
                        HStack {
                            Image("libro 8")
                                .resizable()
                                .frame(width: 120, height: 130, alignment: .center)
                            VStack(alignment: .leading, spacing: 10) {
                                Text("Domain-Driven Design")
                                    .font(.largeTitle)
                                    .foregroundColor(verticalSizeClass == .compact ? .green : .blue)
                                Text("Autor: Eric Evans").bold()
                                Text("Año de publicación: 2003").italic()
                            }
                        }

                        // Libro 9
                        HStack {
                            Image("libro 9")
                                .resizable()
                                .frame(width: 120, height: 130, alignment: .center)
                            VStack(alignment: .leading, spacing: 10) {
                                Text("Legacy Code")
                                    .font(.largeTitle)
                                    .foregroundColor(verticalSizeClass == .compact ? .green : .blue)
                                Text("Autor: Michael Feathers").bold()
                                Text("Año de publicación: 2004").italic()
                            }
                        }

                        // Libro 10
                        HStack {
                            Image("libro 10")
                                .resizable()
                                .frame(width: 120, height: 130, alignment: .center)
                            VStack(alignment: .leading, spacing: 10) {
                                Text("User Story Mapping")
                                    .font(.largeTitle)
                                    .foregroundColor(verticalSizeClass == .compact ? .green : .blue)
                                Text("Autor: Jeff Patton").bold()
                                Text("Año de publicación: 2014").italic()
                            }
                        }
                    }
                }
                .padding()
            }
        }
    }
}

#Preview {
    ContentView()
}
