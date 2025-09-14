//
//  LocationPreviewView.swift
//  SwiftfulMapApp
//
//  Created by Ana Polo on 13/9/25.
//

import SwiftUI

struct LocationPreviewView: View {
    let location: Location
    @Environment(LocationsViewModel.self) private var vm

    var body: some View {
        HStack(alignment: .bottom, spacing: 0) {
            VStack(alignment: .leading, spacing: 16.0) {
                imageSection
                titleSection
            }

            VStack(spacing: 8) {
                learnMoreButton
                nextButton
            }
        }
        .padding(20)
        .background(
            RoundedRectangle(cornerRadius: 10)
                .fill(.ultraThinMaterial)
                .offset(y: 65)
        )
        .cornerRadius(10)
    }
}

extension LocationPreviewView {
    private var imageSection: some View {
        ZStack {
            if let imageNames = location.imageNames.first {
                Image(imageNames)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 100, height: 100)
                    .cornerRadius(10)
            }
        }
        .padding(6)
        .background(.white)
        .cornerRadius(10)
    }

    private var titleSection: some View {
        VStack(alignment: .leading, spacing: 4.0) {
            Text(location.name)
                .font(.title2)
                .bold()

            Text(location.cityName)
                .font(.subheadline)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private var learnMoreButton: some View {
        Button(action: {
            vm.sheetLocation = location
        }) {
            Text("Learn more")
                .foregroundColor(.white)
                .frame(width: 125, height: 35)
        }
        .buttonStyle(.borderedProminent)
    }

    private var nextButton: some View {
        Button(action: {
            vm.nextButtonPressed()
        }) {
            Text("Next")
                .frame(width: 125, height: 35)
        }
        .buttonStyle(.bordered)
    }
}

#Preview {
    ZStack {
        Color.green.edgesIgnoringSafeArea(.all)
        LocationPreviewView(
            location: LocationsDataService.locations.first!
        )
        .padding()
    }
    .environment(LocationsViewModel())
}
