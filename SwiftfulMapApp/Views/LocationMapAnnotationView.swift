//
//  LocationMapAnnotationView.swift
//  SwiftfulMapApp
//
//  Created by Ana Polo on 14/9/25.
//

import SwiftUI

struct LocationMapAnnotationView: View {
    let accentColor = Color("AccentColor")

    var body: some View {
        VStack(spacing: 0) {
            Image(systemName: "map.circle.fill")
                .resizable()
                .scaledToFit()
                .frame(width: 32, height: 32)
                .foregroundStyle(.white)
                .padding(6)
                .background(accentColor)
                .clipShape(Circle())

            Image(systemName: "triangle.fill")
                .resizable()
                .scaledToFit()
                .frame(width: 12, height: 12)
                .foregroundStyle(accentColor)
                .rotationEffect(.degrees(180))
                .offset(x: 0, y: -3)
        }
    }
}

#Preview {
    LocationMapAnnotationView()
}
