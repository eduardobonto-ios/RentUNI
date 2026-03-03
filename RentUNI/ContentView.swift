//
//  ContentView.swift
//  RentUNI
//
//  Created by Mac on 2026-02-28.
//

import SwiftUI

// MARK: - Car Model
struct Car: Identifiable {
    let id = UUID()
    let name: String         // Main display name (model)
    let imageName: String
    let category: Category
    let price: Double        // Rental price in PHP per day
    let modelInfo: String    // E.g., "SUV: Toyota Fortuner"
}

enum Category: String, CaseIterable, Identifiable {
    case all = "All"
    case sedan = "Sedan"
    case suv = "SUV"
    case pickup = "PickUp"
    case hatchback = "Hatchback"
    case l300 = "L300"
    case trucks = "Trucks"
    case sportsCar = "Sports Car"

    var id: String { rawValue }

    static var displayCases: [Category] {
        [.all] + allCases.filter { $0 != .all }
    }
}

// MARK: - Main ContentView
struct ContentView: View {
    // Hardcoded username
    let username: String = "John Doe"

    // Car Data (new entries with model info and price)
    let cars: [Car] = [
        Car(name: "Honda Civic RS", imageName: "sedan_01", category: .sedan, price: 3500, modelInfo: "Sedan: Honda Civic"),
        Car(name: "Toyota Fortuner", imageName: "suv_01", category: .suv, price: 4000, modelInfo: "SUV: Toyota Fortuner"),
        Car(name: "Toyota Hilux GRS", imageName: "pickup_01", category: .pickup, price: 4200, modelInfo: "PickUp: Toyota Hilux GRS"),
        Car(name: "Toyota Wigo", imageName: "hatchback_01", category: .hatchback, price: 2800, modelInfo: "Hatchback: Toyota Wigo"),
        Car(name: "Mitsubishi L300", imageName: "l300_01", category: .l300, price: 4500, modelInfo: "L300: Mitsubishi L300"),
        Car(name: "Container Truck", imageName: "truck_01", category: .trucks, price: 5000, modelInfo: "Truck: Container Truck"),
        Car(name: "Porsche 911", imageName: "sports_01", category: .sportsCar, price: 12000, modelInfo: "Sports Car: Porsche 911"),
        // New demo cars as requested:
        Car(name: "Toyota Fortuner", imageName: "suv_01", category: .suv, price: 5000, modelInfo: "SUV: Toyota Fortuner"),
        Car(name: "Honda Civic Type R", imageName: "sedan_01", category: .sedan, price: 6000, modelInfo: "Sedan: Honda Civic Type R"),
        Car(name: "Mitsubishi L300", imageName: "l300_01", category: .l300, price: 4500, modelInfo: "L300: Mitsubishi L300"),
    ]

    @State private var searchText: String = ""
    @State private var selectedCategory: Category = .all

    var filteredCars: [Car] {
        cars.filter { car in
            // .all shows all cars
            (selectedCategory == .all || car.category == selectedCategory) &&
            (searchText.isEmpty || car.name.localizedCaseInsensitiveContains(searchText) || car.modelInfo.localizedCaseInsensitiveContains(searchText))
        }
    }
    
    var allCars: [Car] {
        cars // For the "Popular vehicles" carousel, showing all
    }

    var body: some View {
        ZStack {
            Color(.systemGray6).ignoresSafeArea()

            VStack(spacing: 0) {
                // Top Section: Background image + black overlay + content
                ZStack {
                    Image("couple_photo")
                        .resizable()
                        .scaledToFill()
                        .frame(height: 210)
                        .clipped()
                        .ignoresSafeArea(edges: .top)
                    Color.black.opacity(0.55)
                        .ignoresSafeArea(edges: .top)

                    VStack(spacing: 12) {
                        // RentUNI at top center
                        Text("RentUNI")
                            .font(.largeTitle).fontWeight(.bold)
                            .foregroundColor(.white)
                            .padding(.vertical, 8)
                            .padding(.horizontal, 38)
                            .background(
                                Capsule()
                                    .fill(Color.black.opacity(0.3))
                            )
                        // Greeting texts
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Hello, \(username)")
                                .font(.title2).fontWeight(.semibold)
                                .foregroundColor(.white)
                            Text("What's your next destination?")
                                .font(.title3)
                                .foregroundColor(.white.opacity(0.85))
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 12)
                        .background(
                            RoundedRectangle(cornerRadius: 28)
                                .fill(Color.black.opacity(0.35))
                        )
                        .padding(.horizontal, 32)
                        .padding(.top, 6)
                    }
                    .padding(.top, 40)
                    .padding(.bottom, 16)
                }
                .frame(height: 210)
                
                // Search bar
                HStack {
                    Image(systemName: "magnifyingglass")
                        .foregroundColor(.gray)
                    TextField("Search car", text: $searchText)
                        .textInputAutocapitalization(.words)
                        .disableAutocorrection(true)
                }
                .padding(12)
                .background(RoundedRectangle(cornerRadius: 14).fill(Color.white).shadow(color: Color.black.opacity(0.04), radius: 2, x: 0, y: 2))
                .padding(.horizontal)
                .padding(.bottom, 6)
                
                // Category Tabs (with 'All')
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 12) {
                        ForEach(Category.displayCases) { category in
                            Button(action: {
                                selectedCategory = category
                            }) {
                                Text(category.rawValue)
                                    .font(.headline)
                                    .foregroundColor(selectedCategory == category ? .white : .primary)
                                    .padding(.horizontal, 18).padding(.vertical, 8)
                                    .background(
                                        RoundedRectangle(cornerRadius: 20)
                                            .fill(selectedCategory == category ? Color.accentColor : Color(.systemGray5))
                                    )
                                    .shadow(color: selectedCategory == category ? Color.accentColor.opacity(0.15) : .clear, radius: 4, x: 0, y: 2)
                            }
                        }
                    }
                    .padding(.horizontal)
                }
                .padding(.bottom, 8)

                // Carousel Cards (big, full width, double height)
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 24) {
                        ForEach(filteredCars) { car in
                            GeometryReader { geometry in
                                CarCardView(
                                    car: car,
                                    width: UIScreen.main.bounds.width * 0.88,
                                    height: 320,
                                    infoAlignment: .trailing // right-aligned info
                                )
                                .frame(width: UIScreen.main.bounds.width * 0.88, height: 320)
                                .padding(.vertical)
                            }
                            .frame(width: UIScreen.main.bounds.width * 0.88, height: 320)
                        }
                    }
                    .padding(.horizontal, 12)
                    .padding(.top, 6)
                }
                .frame(height: 340) // enough for big cards

                // Popular Vehicles Label (not bold)
                HStack {
                    Text("Popular vehicles")
                        .font(.title2)
                        .foregroundColor(.primary)
                    Spacer()
                }
                .padding(.horizontal)
                .padding(.top, 10)
                .padding(.bottom, 0)
                
                // Smaller Carousel for All Vehicles (left-aligned info)
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 16) {
                        ForEach(allCars) { car in
                            CarCardView(
                                car: car,
                                width: UIScreen.main.bounds.width * 0.45,
                                height: 180,
                                infoAlignment: .leading // keep left-aligned for smaller cards
                            )
                            .frame(width: UIScreen.main.bounds.width * 0.45, height: 180)
                        }
                    }
                    .padding(.horizontal, 12)
                    .padding(.top, 4)
                }
                .frame(height: 190)
                
                Spacer()
            }
        }
    }
}

// MARK: - CarCardView
struct CarCardView: View {
    let car: Car
    let width: CGFloat
    let height: CGFloat
    var infoAlignment: HorizontalAlignment = .leading

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            Image(car.imageName)
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width: width - 32, height: height * 0.55)
                .clipped()
                .cornerRadius(18)
                .shadow(radius: 5, y: 4)
            VStack(alignment: infoAlignment, spacing: 6) {
                Text(car.modelInfo)
                    .font(.headline)
                    .foregroundColor(.primary)
                Text(car.name)
                    .font(.title3).fontWeight(.semibold)
                    .foregroundColor(.accentColor)
                Text("₱\(Int(car.price)) / day")
                    .font(.headline)
                    .foregroundColor(.secondary)
            }
            .padding(.horizontal, 4)
            .frame(maxWidth: .infinity, alignment: Alignment(horizontal: infoAlignment, vertical: .center))
        }
        .padding()
        .frame(width: width, height: height, alignment: .top)
        .background(
            RoundedRectangle(cornerRadius: 22)
                .fill(Color.white)
                .shadow(color: Color.black.opacity(0.07), radius: 10, x: 0, y: 2)
        )
    }
}

// MARK: - Preview
#Preview {
    ContentView()
}
