import SwiftUI

struct MainTabView: View {
    @State private var selectedTab: Tab = .home
    @State private var hideTabBar = false

    enum Tab {
        case home, training, center, diet, menu
    }

    var body: some View {
        ZStack {
            Group {
                switch selectedTab {
                case .home:
                    HomeView(hideTabBar: $hideTabBar)
                case .training:
                    TrainingView()
                case .center:
                    TrainingView()
                case .diet:
                    DietView()
                case .menu:
                    HistoryView()
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color.black)
        }
        .ignoresSafeArea()
        .safeAreaInset(edge: .bottom) {
            if !hideTabBar {
                CustomTabBar(selectedTab: $selectedTab)
                    .padding(.horizontal, 16)
                    .padding(.bottom, 8)
            }
        }
        .background(Color.black)
        .animation(.easeInOut(duration: 0.2), value: hideTabBar)
    }
}

struct CustomTabBar: View {
    @Binding var selectedTab: MainTabView.Tab
    private let neon = Color(red: 0.82, green: 0.96, blue: 0.20)

    var body: some View {
        ZStack(alignment: .center) {
            RoundedRectangle(cornerRadius: 28, style: .continuous)
                .fill(
                    LinearGradient(
                        colors: [
                            Color(red: 0.10, green: 0.10, blue: 0.12),
                            Color(red: 0.08, green: 0.08, blue: 0.10)
                        ],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 28, style: .continuous)
                        .stroke(Color.white.opacity(0.05), lineWidth: 1)
                )
                .shadow(color: .black.opacity(0.18), radius: 8, x: 0, y: 4)

            HStack(spacing: 0) {
                TabBarItem(icon: "house.fill", title: "Home", isSelected: selectedTab == .home) {
                    selectedTab = .home
                }
                TabBarItem(icon: "dumbbell.fill", title: "Training", isSelected: selectedTab == .training) {
                    selectedTab = .training
                }
                Color.clear.frame(width: 80).allowsHitTesting(false)
                TabBarItem(icon: "chart.bar.fill", title: "Diet", isSelected: selectedTab == .diet) {
                    selectedTab = .diet
                }
                TabBarItem(icon: "line.3.horizontal", title: "Menu", isSelected: selectedTab == .menu) {
                    selectedTab = .menu
                }
            }
            .frame(height: 86)

            Button { selectedTab = .center } label: {
                ZStack {
                    Circle()
                        .fill(neon)
                        .frame(width: 68, height: 68)
                        .shadow(color: neon.opacity(0.18), radius: 8, x: 0, y: 4)
                    Image(systemName: "list.bullet.clipboard.fill")
                        .font(.system(size: 24, weight: .bold))
                        .foregroundColor(.black)
                }
            }
            .buttonStyle(.plain)
            .offset(y: -22)
        }
        .frame(height: 86)
    }
}

struct TabBarItem: View {
    let icon: String
    let title: String
    let isSelected: Bool
    let action: () -> Void
    private let neon = Color(red: 0.82, green: 0.96, blue: 0.20)

    var body: some View {
        Button(action: action) {
            VStack(spacing: 5) {
                Image(systemName: icon)
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundColor(isSelected ? neon : Color.white.opacity(0.6))
                Text(title)
                    .font(.system(size: 11, weight: .medium))
                    .foregroundColor(isSelected ? neon : Color.white.opacity(0.6))
            }
            .frame(maxWidth: .infinity)
            .frame(height: 86)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
}

struct DietView: View {
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            Text("Diet View").foregroundColor(.white)
        }
    }
}
