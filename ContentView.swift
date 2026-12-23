import SwiftUI

struct ChildStatus: Identifiable {
    let id = UUID()
    let name: String
    let zone: String
    let isSafe: Bool
}

struct ContentView: View {
    @State private var children: [ChildStatus] = [
        ChildStatus(name: "Emil", zone: "Zuhause", isSafe: true),
        ChildStatus(name: "Lotte", zone: "Schule", isSafe: true)
    ]

    var body: some View {
        NavigationStack {
            List {
                Section("Kinder") {
                    ForEach(children) { child in
                        HStack {
                            Image(systemName: child.isSafe ? "checkmark.shield.fill" : "exclamationmark.triangle.fill")
                                .foregroundStyle(child.isSafe ? .green : .orange)
                            VStack(alignment: .leading) {
                                Text(child.name)
                                    .font(.headline)
                                Text(child.zone)
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                            }
                        }
                    }
                }

                Section("Aktive Zonen") {
                    Label("Zuhause", systemImage: "house.fill")
                    Label("Schule", systemImage: "graduationcap.fill")
                    Text("Beispiel-Ansicht — echte GPS-Zonen folgen als Nächstes.")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
            }
            .navigationTitle("RabaukeUnterKontrolle")
        }
    }
}

#Preview {
    ContentView()
}
