//
//  ContentView.swift
//  MicroAdventures
//
//  Created by Sanithu on 2026-06-06.
//

import SwiftUI
import MapKit
import Combine

struct ContentView: View {
    // Filters
    private let allCategories: [AdventureCategory] = AdventureCategory.allCases
    private let allEffortLevels: [EffortLevel] = EffortLevel.allCases

    @State private var showFilters: Bool = false
    @State private var selectedCategories: Set<AdventureCategory> = []
    @State private var selectedEfforts: Set<EffortLevel> = []

    // Data
    @State private var adventures: [Adventure] = SampleData.adventures
    @State private var currentIndex: Int = 0

    // Derived current adventure
    private var currentAdventure: Adventure? {
        filteredAdventures.isEmpty ? nil : filteredAdventures[currentIndex % filteredAdventures.count]
    }

    // Map
    /// The current MapKit camera position used by the Map view.
    ///
    /// This state drives where the map is centered and how it is displayed.
    /// It is initialized in `init()` to a region around the first sample
    /// adventure (or a default fallback), and is updated whenever the
    /// selected/visible adventure changes.
    ///
    /// Updates occur in:
    /// - `updateCameraToCurrent()`: Re-centers the map on the current adventure.
    /// - `goToNextAdventure()`: Advances the index and then recenters the map.
    ///
    /// Binding this state to `Map(position:)` ensures the map UI stays in sync
    /// with the selected adventure and any filter changes that affect which
    /// adventure is currently shown.
    @State private var cameraPosition: MapCameraPosition

    init() {
        // Start centered on the first sample adventure
        if let first = SampleData.adventures.first {
            let region = MKCoordinateRegion(
                center: CLLocationCoordinate2D(latitude: first.latitude, longitude: first.longitude),
                span: MKCoordinateSpan(latitudeDelta: 0.15, longitudeDelta: 0.15)
            )
            _cameraPosition = State(initialValue: .region(region))
        } else {
            let region = MKCoordinateRegion(
                center: CLLocationCoordinate2D(latitude: 37.7456, longitude: -119.5331),
                span: MKCoordinateSpan(latitudeDelta: 0.15, longitudeDelta: 0.15)
            )
            _cameraPosition = State(initialValue: .region(region))
        }
    }

    private var filteredAdventures: [Adventure] {
        adventures.filter { adv in
            let catOK = selectedCategories.isEmpty || selectedCategories.contains(adv.category)
            let effortOK = selectedEfforts.isEmpty || selectedEfforts.contains(adv.effort)
            return catOK && effortOK
        }
    }

    var body: some View {
        NavigationStack {
            ZStack(alignment: .top) {
                Map(position: $cameraPosition) {
                    if let adv = currentAdventure {
                        Marker(adv.locationName, coordinate: CLLocationCoordinate2D(latitude: adv.latitude, longitude: adv.longitude))
                    } else {
                        if let first = adventures.first {
                            Marker(first.locationName, coordinate: CLLocationCoordinate2D(latitude: first.latitude, longitude: first.longitude))
                        }
                    }
                }
                .mapStyle(.standard)
                .ignoresSafeArea()

                // Floating info card below the navigation title
                if let adv = currentAdventure ?? adventures.first {
                    VStack(alignment: .leading, spacing: 8) {
                        // Pills row
                        HStack(spacing: 8) {
                            Text(adv.category.rawValue)
                                .font(.caption.weight(.semibold))
                                .padding(.horizontal, 10)
                                .padding(.vertical, 6)
                                .background(Capsule().fill(Color.blue.opacity(0.15)))
                                .foregroundStyle(.blue)

                            Text(adv.effort.rawValue)
                                .font(.caption.weight(.semibold))
                                .padding(.horizontal, 10)
                                .padding(.vertical, 6)
                                .background(Capsule().fill(Color.orange.opacity(0.15)))
                                .foregroundStyle(.orange)

                            Spacer(minLength: 0)
                        }

                        // Title
                        Text(adv.title)
                            .font(.headline.weight(.bold))
                            .foregroundStyle(.primary)
                            .lineLimit(2)

                        // Description
                        Text(adv.description)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                            .lineLimit(3)

                        // Location name
                        HStack(spacing: 6) {
                            Image(systemName: "mappin.and.ellipse")
                            Text(adv.locationName)
                        }
                        .font(.footnote)
                        .foregroundStyle(.secondary)

                        // Bottom row with status button aligned to bottom-right
                        HStack {
                            Spacer()
                            Button {
                                toggleCompleted(for: adv)
                            } label: {
                                Label(adv.isCompleted ? "Completed" : "Mark Complete", systemImage: adv.isCompleted ? "checkmark.circle.fill" : "circle")
                                    .font(.subheadline.weight(.semibold))
                                    .padding(.horizontal, 12)
                                    .padding(.vertical, 8)
                                    .background(Capsule().fill(adv.isCompleted ? Color.green.opacity(0.2) : Color.gray.opacity(0.15)))
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(16)
                    .background(
                        // Card styling with rounded rect and material
                        RoundedRectangle(cornerRadius: 16, style: .continuous)
                            .fill(.ultraThinMaterial)
                            .shadow(color: .black.opacity(0.15), radius: 10, x: 0, y: 6)
                    )
                    .padding(.horizontal, 16)
                    .padding(.top, 8) // position just under the nav bar area
                }

                // Bottom floating Next Adventure button
                VStack {
                    Spacer()
                    Button {
                        goToNextAdventure()
                    } label: {
                        HStack(spacing: 8) {
                            Image(systemName: "arrow.right.circle.fill")
                            Text("Next Adventure")
                                .fontWeight(.semibold)
                        }
                        .font(.headline)
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(
                            RoundedRectangle(cornerRadius: 14, style: .continuous)
                                .fill(Color.accentColor)
                                .shadow(color: .black.opacity(0.2), radius: 10, x: 0, y: 6)
                        )
                    }
                    .buttonStyle(.plain)
                    .padding(.horizontal, 24)
                    .padding(.bottom, 24)
                }
            }
            .navigationTitle("Micro Adventures")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showFilters.toggle()
                    } label: {
                        Label("Filter", systemImage: "line.3.horizontal.decrease.circle")
                    }
                }
            }
            .sheet(isPresented: $showFilters) {
                NavigationStack {
                    List {
                        Section(header: Text("Categories")) {
                            Toggle(isOn: Binding(
                                get: { selectedCategories.count == allCategories.count },
                                set: { newValue in
                                    selectedCategories = newValue ? Set(allCategories) : []
                                }
                            )) {
                                Text("Select All Categories")
                            }
                            ForEach(allCategories) { category in
                                let isOn = Binding(
                                    get: { selectedCategories.contains(category) },
                                    set: { newValue in
                                        if newValue { selectedCategories.insert(category) } else { selectedCategories.remove(category) }
                                        resetIndexIfNeeded()
                                    }
                                )
                                Toggle(category.rawValue, isOn: isOn)
                            }
                        }

                        Section(header: Text("Effort Levels")) {
                            Toggle(isOn: Binding(
                                get: { selectedEfforts.count == allEffortLevels.count },
                                set: { newValue in
                                    selectedEfforts = newValue ? Set(allEffortLevels) : []
                                }
                            )) {
                                Text("Select All Effort Levels")
                            }
                            ForEach(allEffortLevels) { effort in
                                let isOn = Binding(
                                    get: { selectedEfforts.contains(effort) },
                                    set: { newValue in
                                        if newValue { selectedEfforts.insert(effort) } else { selectedEfforts.remove(effort) }
                                        resetIndexIfNeeded()
                                    }
                                )
                                Toggle(effort.rawValue, isOn: isOn)
                            }
                        }
                    }
                    .navigationTitle("Filters")
                    .toolbar {
                        ToolbarItem(placement: .topBarLeading) {
                            Button("Clear") {
                                selectedCategories.removeAll()
                                selectedEfforts.removeAll()
                                resetIndexIfNeeded()
                            }
                        }
                        ToolbarItem(placement: .topBarTrailing) {
                            Button("Done") {
                                showFilters = false
                                resetIndexIfNeeded()
                            }
                        }
                    }
                }
                .presentationDetents([.medium, .large])
            }
            .onChange(of: currentAdventure?.id) { _, _ in
                updateCameraToCurrent()
            }
        }
    }

    private func goToNextAdventure() {
        guard !filteredAdventures.isEmpty else { return }
        currentIndex = (currentIndex + 1) % filteredAdventures.count
        updateCameraToCurrent()
    }

    private func resetIndexIfNeeded() {
        currentIndex = 0
    }

    private func updateCameraToCurrent() {
        guard let adv = currentAdventure else { return }
        let region = MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: adv.latitude, longitude: adv.longitude),
            span: MKCoordinateSpan(latitudeDelta: 0.15, longitudeDelta: 0.15)
        )
        cameraPosition = .region(region)
    }

    private func toggleCompleted(for adventure: Adventure) {
        if let idx = adventures.firstIndex(where: { $0.id == adventure.id }) {
            adventures[idx].isCompleted.toggle()
        }
    }
}

#Preview {
    ContentView()
}
