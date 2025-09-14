//
//  LocarionsView.swift
//  SwiftfulMapApp
//
//  Created by Ana Polo on 12/9/25.
//

import MapKit
import SwiftUI

struct LocationsView: View {
    @Bindable var vm: LocationsViewModel
    let maxWithForIpad: CGFloat = 700

    var body: some View {
        ZStack {
            mapLayer
            VStack(spacing: 0) {
                header
                Spacer()
                locationPreviewStack
            }
        }
        .sheet(item: $vm.sheetLocation, onDismiss: nil) { location in
            LocationDetailView(location: location, vm: vm)
                .presentationSizing(.page)
        }
    }
}

extension LocationsView {
    private var header: some View {
        VStack {
            Button(action: vm.toggleLocationsList) {
                Text(vm.mapLocation.name + ", " + vm.mapLocation.cityName)
                    .font(.title2)
                    .bold()
                    .frame(height: 55)
                    .frame(maxWidth: .infinity)
                    .animation(.none, value: vm.mapPosition)
                    .overlay(alignment: .leading) {
                        arrow
                    }
            }
            .foregroundStyle(.primary)
            if vm.showLocationsList {
                LocationsListView()
            }
        }
        .background(.thinMaterial)
        .cornerRadius(10)
        .shadow(color: Color.black.opacity(0.3), radius: 20, x: 0, y: 15)
        .padding()
        .frame(maxWidth: maxWithForIpad)
    }

    private var arrow: some View {
        Image(systemName: "arrow.down")
            .font(.headline)
            .foregroundColor(.primary)
            .padding()
            .rotationEffect(Angle(degrees: vm.showLocationsList ? 180 : 0))
    }

    private var mapLayer: some View {
        Map(position: $vm.mapPosition) {
            ForEach(vm.locations) { location in
                Annotation(
                    location.name,
                    coordinate: CLLocationCoordinate2D(
                        latitude: location.coordinates.latitude,
                        longitude: location.coordinates.longitude
                    )
                ) {
                    LocationMapAnnotationView()
                        .scaleEffect(vm.mapLocation == location ? 1 : 0.7)
                        .shadow(radius: 10)
                        .onTapGesture {
                            vm.showNextLocation(location: location)
                        }
                }
            }
        }
        .ignoresSafeArea()
    }

    private var locationPreviewStack: some View {
        ZStack {
            ForEach(vm.locations) { location in
                if vm.mapLocation == location {
                    LocationPreviewView(location: location)
                        .shadow(color: Color.black.opacity(0.3), radius: 20)
                        .padding(.horizontal)
                        .frame(maxWidth: maxWithForIpad)
                        // este frame es para que la animacion funcione bien añadiendo un frame que ocupe todo de ancho
                        .frame(maxWidth: .infinity)
                        .transition(.asymmetric(
                            insertion: .move(edge: .trailing), removal: .move(edge: .leading)
                        ))
                }
            }
        }
    }
}

#Preview {
    LocationsView(vm: LocationsViewModel())
        .environment(LocationsViewModel())
}
