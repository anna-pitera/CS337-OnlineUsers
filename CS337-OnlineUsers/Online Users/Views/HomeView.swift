//
//  HomeView.swift
//  Online Users
//
//  Created by Anna R. Pitera on 11/29/26.
//

import SwiftUI

struct HomeView: View {
    @State private var vm = OnlineViewModel()
    
    var body: some View {
        VStack(spacing: 0) {
            ScreenTitleView(title: "Online Now")
            
            List(vm.onlineUsers, id: \.id) { user in
                HStack(spacing: 10) {
                    Circle()
                        .fill(.green)
                        .frame(width: 10, height: 10)
                    VStack(alignment: .leading) {
                        Text(user.name)
                        Text(user.email)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                        Text("\(user.town), \(user.state)")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                        if let lastLoggedIn = user.lastLoggedIn {
                            Text("Last Login: \(lastLoggedIn.formatted(date: .abbreviated, time: .shortened))")
                                .font(.caption)
                                .foregroundStyle(.green)
                        }
                    }
                }
            }
            .contentMargins(.top, 0, for: .scrollContent) // remove awkward extra space at the top of the list
            .toolbar {
                ToolbarItem(placement: .bottomBar) {
                    Button("Sign Out") {
                        Task { try? await AuthService.shared.signOut() }
                    }
                }
            }
            .onAppear { vm.start() }
            .onDisappear { vm.stop() }
        }
        .background(Color(.systemGroupedBackground))
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationView { HomeView() }
}
