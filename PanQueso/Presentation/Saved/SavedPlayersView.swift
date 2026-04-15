//
//  SavedPlayersView.swift
//  PanQueso
//

import SwiftData
import SwiftUI

struct SavedPlayersView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    @State private var viewModel: SavedPlayersViewModel?
    @State private var errorCarga: String?
    @State private var mostrarError = false

    var onSeleccionar: (Player) -> Void

    var body: some View {
        Group {
            if let vm = viewModel {
                listContent(vm)
            } else {
                ProgressView()
            }
        }
        .navigationTitle("Jugadores guardados")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                Button("Cerrar") {
                    dismiss()
                }
            }
        }
        .task {
            if viewModel == nil {
                viewModel = SavedPlayersViewModel(repository: SavedPlayersRepository(modelContext: modelContext))
            }
            recargar()
        }
        .alert("Error", isPresented: $mostrarError) {
            Button("OK", role: .cancel) {}
        } message: {
            Text(errorCarga ?? "")
        }
    }

    @ViewBuilder
    private func listContent(_ vm: SavedPlayersViewModel) -> some View {
        if vm.jugadores.isEmpty {
            ContentUnavailableView(
                "Sin jugadores",
                systemImage: "person.crop.circle.badge.plus",
                description: Text("Guarda un jugador desde la pantalla principal.")
            )
        } else {
            List {
                ForEach(vm.jugadores) { jugador in
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(jugador.nombre)
                            if jugador.esPortero {
                                Text("Portero")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                        }
                        Spacer()
                        Image(systemName: "plus.circle.fill")
                            .foregroundStyle(.tint)
                    }
                    .contentShape(Rectangle())
                    .onTapGesture {
                        onSeleccionar(jugador)
                        dismiss()
                    }
                    .swipeActions(edge: .trailing, allowsFullSwipe: true) {
                        Button(role: .destructive) {
                            eliminar(vm: vm, id: jugador.id)
                        } label: {
                            Label("Eliminar", systemImage: "trash")
                        }
                    }
                }
            }
        }
    }

    private func eliminar(vm: SavedPlayersViewModel, id: UUID) {
        do {
            try vm.eliminar(id: id)
        } catch {
            errorCarga = error.localizedDescription
            mostrarError = true
        }
    }

    private func recargar() {
        guard let vm = viewModel else { return }
        do {
            try vm.recargar()
        } catch {
            errorCarga = error.localizedDescription
            mostrarError = true
        }
    }
}

#Preview {
    NavigationStack {
        SavedPlayersView { _ in }
    }
    .modelContainer(for: SavedPlayerEntity.self, inMemory: true)
}
