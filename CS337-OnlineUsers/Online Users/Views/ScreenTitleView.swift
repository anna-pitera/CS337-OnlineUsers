//
//  ScreenTitle.swift
//  Online Users
//
//  Created by Anna R. Pitera on 11/29/26.
//

import SwiftUI

// this struct basically standardizes the title and headlines for each view (HomeView, RegisterView, and SignInView) so they all have the exact same layout with the exact same vertical and horizontal spacings/paddings
// it also makes the code more modular so I don't have to repeat the same text formatting lines at the beginning of every view

struct ScreenTitleView: View {
    let title: String
    
    var body: some View {
        VStack(spacing: 0) {
            Text("👤 Who's Online?")
                .font(.largeTitle)
                .bold()
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal)
                .padding(.top, 8)
                .padding(.bottom, 10)
            
            Divider()
                .padding(.horizontal, 10)
            
            Text(title)
                .font(.headline)
                .foregroundStyle(.secondary)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal)
                .padding(.vertical, 10)
        }
    }
}

#Preview {
    ScreenTitleView(title: "Sign In") // test with preview
}
