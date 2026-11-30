import SwiftUI

struct SettingsView: View {
    @Binding var minMagnitude: Double
    @Binding var radiusKm: Double
    @Environment(\.dismiss) var dismiss

    var body: some View {
        NavigationStack {
            Form {
                Section("Filtry wstrząsów") {
                    VStack(alignment: .leading) {
                        Text("Minimalna magnituda: \(minMagnitude, specifier: "%.1f")")
                        Slider(value: $minMagnitude, in: 1.0...8.0, step: 0.5)
                    }

                    VStack(alignment: .leading) {
                        Text("Promień wyszukiwania: \(Int(radiusKm)) km")
                        Slider(value: $radiusKm, in: 50...2000, step: 50)
                    }
                }
            }
            .navigationTitle("Ustawienia")
            .toolbar {
                Button("Gotowe") {
                    dismiss()
                }
            }
        }
    }
}
