import SwiftUI

struct MainViewTemplate: View {
    @State var minMagnitude = 3.0
    @State var radiusKm = 500.0
    @State var showSettings = false

    let quakeCount = 0
    let lastUpdated = "Aktualizacja: --:--:--"
    let isLoading = false
    let errorMessage: String? = nil

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Image(systemName: "checkmark.shield.fill")
                    .font(.title2)
                    .foregroundStyle(.green)

                VStack(alignment: .leading) {
                    Text("Brak zagrożenia")
                        .font(.headline)
                    Text("Brak wstrząsów ≥ \(minMagnitude, specifier: "%.1f") w promieniu \(Int(radiusKm)) km")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }

                Spacer()

                Button {
                    showSettings = true
                } label: {
                    Image(systemName: "gearshape.fill")
                        .font(.title3)
                }
            }
            .padding()
            .background(.thinMaterial)

            VStack(spacing: 8) {
                if isLoading {
                    ProgressView("Pobieranie danych")
                }

                Text("Miejsce na mapę")
                    .font(.headline)
                    .foregroundStyle(.secondary)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(.quaternary, in: RoundedRectangle(cornerRadius: 16))
            .padding()

            VStack(alignment: .leading, spacing: 8) {
                if let errorMessage {
                    Label(errorMessage, systemImage: "exclamationmark.triangle.fill")
                        .font(.footnote)
                        .foregroundStyle(.orange)
                }

                HStack {
                    VStack(alignment: .leading) {
                        Text("\(quakeCount) wstrząsów w ostatnich 24 h")
                            .font(.footnote)
                        Text(lastUpdated)
                            .font(.caption2)
                            .foregroundStyle(.secondary)
                    }

                    Spacer()

                    Button { } label: {
                        Label("Odśwież", systemImage: "arrow.clockwise")
                    }
                    .buttonStyle(.borderedProminent)
                    .disabled(isLoading)
                }

                Text("Potrząśnij telefonem, aby przejść do najsilniejszego wstrząsu.")
                    .font(.caption2)
                    .foregroundStyle(.secondary)
            }
            .padding()
            .background(.regularMaterial)
        }
        .sheet(isPresented: $showSettings) {
            SettingsView(minMagnitude: $minMagnitude, radiusKm: $radiusKm)
        }
    }
}
