//
//  RegisterView.swift
//  Online Users
//
//  Created by Anna R. Pitera on 11/29/26.
//

import SwiftUI

struct RegisterView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var name = ""
    @State private var town = ""
    @State private var state = ""
    @State private var email = ""
    @State private var password = ""
    @State private var lastLoggedIn = Date.now.formatted()
    @State private var errorMessage: String?
    
    private var canRegister: Bool {
        !name.isEmpty && !email.isEmpty && !password.isEmpty
    }
    
    var body: some View {
        VStack(spacing: 0) {
            ScreenTitleView(title: "Register")

            Form {
                Section {
                    TextField("Name", text: $name)
                    TextField("Town", text: $town)
                    TextField("State", text: $state)
                    TextField("Email", text: $email)
                        .textInputAutocapitalization(.never)
                        .keyboardType(.emailAddress)
                        .autocorrectionDisabled()
                    SecureField("Password (6+ characters)", text: $password)
                }
                
                if let errorMessage {
                    Section {
                        Text(errorMessage)
                            .foregroundStyle(.red)
                    }
                }
            }
            .contentMargins(.top, 0, for: .scrollContent) // remove awkward extra space at the top of the form
            .scrollDisabled(true)
            
            Button {
                register()
            } label: {
                Text("Register")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .buttonBorderShape(.capsule)
            .controlSize(.large)
            .padding(.horizontal)
            .disabled(!canRegister)
            
            Button {
                dismiss()
            } label: {
                Text("Back to sign in")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            .padding(.top, 8)
            
            Spacer()
        }
        .background(Color(.systemGroupedBackground))
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true)
    }
    
    private func register() {
        Task {
            do {
                try await AuthService.shared.register(name: name, email: email, password: password, town: town, state: state)
            } catch {
                errorMessage = error.localizedDescription
            }
        }
    }
}

#Preview {
    NavigationView { RegisterView() }
}
