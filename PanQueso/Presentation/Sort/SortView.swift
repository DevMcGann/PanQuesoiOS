//
//  SortView.swift
//  PanQueso
//

import SwiftUI

struct SortView: View {
    let jugadores: [Player]
    @State private var viewModel: SortViewModel

    init(jugadores: [Player]) {
        self.jugadores = jugadores
        _viewModel = State(initialValue: SortViewModel(jugadores: jugadores))
    }

    var body: some View {
        VStack(spacing: 0) {
            HStack(alignment: .top, spacing: 12) {
                columnaEquipo(titulo: "Equipo A", jugadores: viewModel.equipoA, color: .blue)
                columnaEquipo(titulo: "Equipo B", jugadores: viewModel.equipoB, color: .green)
            }
            .padding()

            Spacer(minLength: 8)

            Button {
                viewModel.sortear()
            } label: {
                Text("Sortear")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.bordered)
            .controlSize(.large)
            .padding(.horizontal)
            .padding(.bottom, 16)
        }
        .navigationTitle("Equipos")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func columnaEquipo(titulo: String, jugadores: [Player], color: Color) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(titulo)
                .font(.headline)
                .foregroundStyle(color)
                .frame(maxWidth: .infinity, alignment: .leading)

            ScrollView {
                LazyVStack(alignment: .leading, spacing: 6) {
                    ForEach(jugadores) { j in
                        HStack {
                            Text(j.nombre)
                                .font(.subheadline)
                            if j.esPortero {
                                Text("ARQ")
                                    .font(.caption2.weight(.bold))
                                    .padding(.horizontal, 6)
                                    .padding(.vertical, 2)
                                    .background(color.opacity(0.2))
                                    .clipShape(Capsule())
                            }
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                    }
                }
            }
            .frame(maxHeight: .infinity)
        }
        .padding(12)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}

#Preview {
    NavigationStack {
        SortView(jugadores: [
            Player(nombre: "Ana", esPortero: true),
            Player(nombre: "Luis", esPortero: true),
            Player(nombre: "Pepe", esPortero: false),
            Player(nombre: "Marta", esPortero: false)
        ])
    }
}
