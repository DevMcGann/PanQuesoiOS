//
//  MainView.swift
//  PanQueso
//

import SwiftUI

struct MainView: View {
    @Environment(\.modelContext) private var modelContext
    @State private var viewModel: MainViewModel?
    @State private var mostrarCargar = false
    @State private var mostrarErrorGuardar = false
    @State private var errorGuardar: String?
    @State private var jugadorPendienteEliminar: Player?

    var body: some View {
        Group {
            if let vm = viewModel {
                mainContent(vm)
            } else {
                ProgressView()
            }
        }
        .onAppear {
            if viewModel == nil {
                viewModel = MainViewModel(repository: SavedPlayersRepository(modelContext: modelContext))
            }
        }
        .navigationTitle("Sorteo fútbol")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("Cargar") {
                    mostrarCargar = true
                }
            }
        }
        .sheet(isPresented: $mostrarCargar) {
            NavigationStack {
                SavedPlayersView { player in
                    viewModel?.añadirDesdeGuardado(player)
                }
            }
        }
    }

    @ViewBuilder
    private func mainContent(_ model: MainViewModel) -> some View {
        @Bindable var vm = model
        VStack(spacing: 0) {
            jugadoresGrid(vm)

            formulario(vm)

            if let err = vm.mensajeError {
                Text(err)
                    .font(.caption)
                    .foregroundStyle(.red)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal)
            }

            NavigationLink {
                SortView(jugadores: vm.jugadores)
            } label: {
                Text("Sortear")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.bordered)
            .controlSize(.large)
            .padding(.horizontal)
            .padding(.top, 8)
            .padding(.bottom, 8)
            .disabled(!vm.puedeSortear)
        }
        .alert("No se pudo guardar", isPresented: $mostrarErrorGuardar, actions: {
            Button("OK", role: .cancel) {}
        }, message: {
            Text(errorGuardar ?? "")
        })
        .alert("Eliminar jugador", isPresented: Binding(
            get: { jugadorPendienteEliminar != nil },
            set: { if !$0 { jugadorPendienteEliminar = nil } }
        )) {
            Button("Eliminar", role: .destructive) {
                if let p = jugadorPendienteEliminar {
                    vm.quitarJugador(id: p.id)
                }
                jugadorPendienteEliminar = nil
            }
            Button("Cancelar", role: .cancel) {
                jugadorPendienteEliminar = nil
            }
        } message: {
            Text("¿Quitar a \(jugadorPendienteEliminar?.nombre ?? "") de la lista?")
        }
    }

    private func jugadoresGrid(_ vm: MainViewModel) -> some View {
        let columnas = [
            GridItem(.adaptive(minimum: 100), spacing: 8, alignment: .top)
        ]

        return ScrollView {
            LazyVGrid(columns: columnas, spacing: 8) {
                ForEach(vm.jugadores) { jugador in
                    jugadorCelda(jugador)
                        .contentShape(Rectangle())
                        .onTapGesture {
                            jugadorPendienteEliminar = jugador
                        }
                }
            }
            .padding()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        .background(Color(.secondarySystemBackground))
    }

    private func jugadorCelda(_ jugador: Player) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(jugador.nombre)
                .font(.subheadline.weight(.medium))
                .lineLimit(2)
                .minimumScaleFactor(0.8)
            if jugador.esPortero {
                Text("Portero")
                    .font(.caption2)
                    .foregroundStyle(.secondary)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(8)
        .background(Color(.tertiarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 8))
    }

    private func formulario(_ model: MainViewModel) -> some View {
        @Bindable var vm = model
        return VStack(alignment: .leading, spacing: 12) {
            TextField("Nombre del jugador", text: $vm.nombreBorrador)
            .textFieldStyle(.roundedBorder)
            .textInputAutocapitalization(.words)

            Toggle("Es portero", isOn: $vm.esPorteroBorrador)

            HStack {
                Button("Añadir") {
                    vm.añadirJugador()
                }
                .buttonStyle(.bordered)

                Button("Guardar") {
                    do {
                        try vm.guardarBorradorEnDispositivo()
                    } catch {
                        errorGuardar = error.localizedDescription
                        mostrarErrorGuardar = true
                    }
                }
                .buttonStyle(.bordered)
            }

            Text("Cantidad de jugadores: \(vm.jugadores.count)")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .padding()
    }
}


#Preview {
    NavigationStack {
        MainView()
    }
    .modelContainer(for: SavedPlayerEntity.self, inMemory: true)
}
