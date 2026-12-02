import SwiftUI

struct ContentView: View {
    @State private var auth = AuthService.shared
    
    var body: some View {
        Group {
            if auth.isSignedIn {
                HomeView()
            } else {
                SignInView()
            }
        }
        .task {
            await auth.restoreSession()
        }
    }
}

#Preview {
    NavigationView { ContentView() }
}
