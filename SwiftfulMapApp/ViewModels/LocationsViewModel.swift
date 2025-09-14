//
//  LocationsViewModel.swift
//  SwiftfulMapApp
//
//  Created by Ana Polo on 12/9/25.
//

import MapKit
import SwiftUI

@Observable class LocationsViewModel {
    var locations: [Location]
    var mapLocation: Location {
        didSet {
            // Cuando se actualiza mapLocation, autimaticamente actualizamos mapPosition
            updateMapPosition(location: mapLocation)
        }
    }

    // Current position on map
    var mapPosition: MapCameraPosition = .region(MKCoordinateRegion())

    var showLocationsList: Bool = false

    var sheetLocation: Location?

    init() {
        let locations = LocationsDataService.locations
        self.locations = locations
        self.mapLocation = locations.first!
        updateMapPosition(location: mapLocation)
    }

    private func updateMapPosition(location: Location) {
        withAnimation(.easeInOut) {
            mapPosition = MapCameraPosition.region(
                MKCoordinateRegion(
                    center: location.coordinates,
                    span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.1)
                )
            )
        }
    }

    func toggleLocationsList() {
        withAnimation(.easeInOut) {
            showLocationsList.toggle()
        }
    }

    func showNextLocation(location: Location) {
        withAnimation(.easeInOut) {
            mapLocation = location
            showLocationsList = false
        }
    }

    func nextButtonPressed() {
        // Get current location
        guard let index = locations.firstIndex(where: { $0 == mapLocation }) else {
            print("Could not find current index in locations array! Should never happen")
            return
        }

        // Check if the index is valid
        let nextIndex = index + 1
        guard locations.indices.contains(nextIndex) else {
            // Next index is NOT valid
            // restart to 0
            guard let firstLocation = locations.first else { return }
            showNextLocation(location: firstLocation)
            return
        }

        // Next is valid
        // It is save to access directly to the the array index because
        // we already check that the index exist in the guard check
        let nextLocation = locations[nextIndex]
        showNextLocation(location: nextLocation)
    }
}
