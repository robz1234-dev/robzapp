
import SwiftUI

@main
struct ROBYSystemApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .preferredColorScheme(.dark)
        }
    }
}

struct ContentView: View {
    @State private var selected = 0

    private let green = Color(red: 0.25, green: 0.95, blue: 0.55)

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [.black, Color(red: 0.03, green: 0.12, blue: 0.09)],
                startPoint: .top,
                endPoint: .bottom
            ).ignoresSafeArea()

            VStack(spacing: 20) {
                HStack {
                    VStack(alignment: .leading) {
                        Text("ROBzTECH")
                            .font(.caption.bold())
                            .foregroundStyle(green)
                        Text("ROBY SYSTEM")
                            .font(.largeTitle.bold())
                    }
                    Spacer()
                    Image(systemName: "gearshape.2.fill")
                        .font(.title)
                        .foregroundStyle(green)
                }

                TabView(selection: $selected) {
                    dashboard.tag(0)
                    settings.tag(1)
                    diagnostics.tag(2)
                }
                .tabViewStyle(.page(indexDisplayMode: .never))

                HStack {
                    tab("house.fill", 0)
                    tab("gearshape.fill", 1)
                    tab("waveform.path.ecg", 2)
                }
                .padding()
                .background(.ultraThinMaterial)
                .clipShape(RoundedRectangle(cornerRadius: 25))
            }
            .padding()
        }
    }

    var dashboard: some View {
        VStack(spacing: 18) {
            card("Bienvenue sur ROBY SYSTEM",
                 subtitle: "Votre espace système",
                 icon: "iphone.gen3")

            HStack {
                card("Batterie", subtitle: "État de l'appareil",
                     icon: "battery.100percent")
                card("Stockage", subtitle: "Informations",
                     icon: "internaldrive")
            }

            card("Centre de contrôle",
                 subtitle: "Raccourcis ROBY SYSTEM",
                 icon: "slider.horizontal.3")

            Spacer()
        }
        .padding(.top)
    }

    var settings: some View {
        VStack(spacing: 16) {
            Text("Réglages")
                .font(.largeTitle.bold())
            card("Apparence", subtitle: "Thèmes et couleurs",
                 icon: "paintpalette.fill")
            card("Interface", subtitle: "Personnalisation",
                 icon: "rectangle.on.rectangle")
            card("À propos", subtitle: "ROBzTECH × VASKTECH",
                 icon: "info.circle.fill")
            Spacer()
        }
        .padding(.top)
    }

    var diagnostics: some View {
        VStack(spacing: 16) {
            Text("Diagnostics")
                .font(.largeTitle.bold())
            card("État général", subtitle: "Diagnostic de l'application",
                 icon: "checkmark.shield.fill")
            card("Informations iOS", subtitle: "Version et appareil",
                 icon: "info.circle")
            Spacer()
        }
        .padding(.top)
    }

    func card(_ title: String, subtitle: String, icon: String) -> some View {
        HStack(spacing: 14) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundStyle(green)
                .frame(width: 45)

            VStack(alignment: .leading, spacing: 5) {
                Text(title).font(.headline)
                Text(subtitle)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            Spacer()
            Image(systemName: "chevron.right")
                .foregroundStyle(.secondary)
        }
        .padding()
        .background(.ultraThinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 20))
    }

    func tab(_ icon: String, _ index: Int) -> some View {
        Button {
            selected = index
        } label: {
            Image(systemName: icon)
                .font(.title2)
                .foregroundStyle(selected == index ? green : .gray)
                .frame(maxWidth: .infinity)
        }
    }
}
