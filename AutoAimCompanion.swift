import SwiftUI

@main
struct AutoAimCompanionApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

struct ContentView: View {
    @State private var showMenu = true
    @State private var aimAssist = true
    @State private var smartDodge = true
    @State private var showArena = false

    var body: some View {
        ZStack {
            Color(red: 0.07, green: 0.06, blue: 0.13)
                .ignoresSafeArea()

            VStack(spacing: 22) {
                Text("AUTO AIM BS")
                    .font(.system(size: 32, weight: .black))
                    .foregroundColor(.white)

                Text("Tale Brawl Style")
                    .foregroundColor(.purple)

                if showMenu {
                    VStack(spacing: 18) {
                        Toggle("Aim Assistant", isOn: $aimAssist)
                        Toggle("Smart Dodge", isOn: $smartDodge)

                        Button("Открыть тренировочную арену") {
                            showArena = true
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(.purple)

                        Button("Скрыть меню") {
                            showMenu = false
                        }
                        .foregroundColor(.white)
                    }
                    .padding()
                    .background(Color.white.opacity(0.08))
                    .cornerRadius(20)
                    .foregroundColor(.white)
                } else {
                    Button("AA") {
                        showMenu = true
                    }
                    .font(.largeTitle.bold())
                    .foregroundColor(.white)
                    .frame(width: 85, height: 85)
                    .background(Color.purple)
                    .clipShape(Circle())
                }

                Spacer()

                Text("Companion App • Training Demo")
                    .font(.caption)
                    .foregroundColor(.gray)
            }
            .padding()
        }
        .sheet(isPresented: $showArena) {
            VStack(spacing: 20) {
                Text("TRAINING ARENA")
                    .font(.largeTitle.bold())

                Text("Демонстрационная тренировочная зона")
                    .multilineTextAlignment(.center)

                Image(systemName: "scope")
                    .font(.system(size: 75))
                    .foregroundColor(.purple)

                Button("Закрыть") {
                    showArena = false
                }
                .buttonStyle(.borderedProminent)
                .tint(.purple)
            }
            .padding()
        }
    }
}
