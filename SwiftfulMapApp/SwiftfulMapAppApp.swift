//
//  SwiftfulMapAppApp.swift
//  SwiftfulMapApp
//
//  Created by Ana Polo on 12/9/25.
//

import SwiftUI

@main
struct SwiftfulMapAppApp: App {
    @State var vm = LocationsViewModel()

    var body: some Scene {
        WindowGroup {
            LocationsView(vm: vm)
                .environment(vm)
        }
    }
}
