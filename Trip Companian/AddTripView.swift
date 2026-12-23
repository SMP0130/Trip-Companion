//
//  AddTripView.swift
//  Trip Companian
//
//  Created by Patel Smit on 19/12/26.
//

import SwiftUI
import SwiftData

struct AddTripView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext
    @State private var vm = AddTripViewModel()
    @State private var selectedCity : GeoResult?
    @State private var startDate : Date = .now
    @State private var endDate : Date = .now
    @State private var showStartPicker = false
    @State private var showEndPicker = false
    @State private var budget: Double?
    @State private var errorMessage: String?
    
    var body: some View {
        NavigationStack {
         
                    ZStack(alignment: .top) {                       // layers start at the top
                        // Layer 1: background
                        LinearGradient(
                            colors: [Color.orange.opacity(0.85), Color.pink.opacity(0.8), Color.purple.opacity(0.9)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                        .ignoresSafeArea()
                        
                        // Layer 2: form content, pushed below the search bar
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Destination")
                                .font(.title2)
                                .bold()
                                .foregroundStyle(.primary.opacity(0.8))
                            
                            if let city = selectedCity {
                                formattedField(title: "\(city.name), \(city.country)")
                            } else {
                                formattedField(title: "Select a city by searching")
                            }
                            
                            Text("Dates")
                                .font(.title2)
                                .bold()
                                .foregroundStyle(.primary.opacity(0.8))
                            
                            Section("Start Date"){
                                Button{
                                    showStartPicker = true
                                }label: {
                                    formattedField(title: startDate.formatted(.dateTime.day().month().year()))
                                        .foregroundStyle(.black)
                                }
                            }
                            Section("End Date"){
                                Button{
                                    showEndPicker = true
                                }label: {
                                    formattedField(title: endDate.formatted(.dateTime.day().month().year()))
                                        .foregroundStyle(.black)
                                }
                            }
                            
                            Text("Budget")
                                .font(.title2)
                                .bold()
                                .foregroundStyle(.primary.opacity(0.8))
                            
                            TextField("Budget", value: $budget,format:.number)
                                .keyboardType(.numberPad)
                                .bold()
                                .frame(maxWidth: .infinity,alignment: .leading)
                                .foregroundStyle(.secondary)
                                .padding(.horizontal)
                                .padding()
                                .frame(height: 55)
                                .glassEffect(.regular, in: .rect(cornerRadius: 20))
                                .overlay(RoundedRectangle(cornerRadius: 20).strokeBorder(.white.opacity(0.3), lineWidth: 1))
                            
                            
                            
                            
                            
                            Spacer()
                        }
                        .padding()
                        .padding(.top, 70)                          // room for the search bar
                        .frame(maxWidth: .infinity, alignment: .leading)
                        
                        // Layer 3: search bar and dropdown, always on top
                        VStack(spacing: 8) {
                            HStack {
                                Image(systemName: "magnifyingglass")
                                    .foregroundStyle(.secondary)
                                TextField("Search city", text: $vm.searchText)
                                    .autocorrectionDisabled()
                                if !vm.searchText.isEmpty {
                                    Button { vm.searchText = "" } label: {
                                        Image(systemName: "xmark.circle.fill")
                                            .foregroundStyle(.secondary)
                                    }
                                }
                            }
                            .padding(12)
                            .glassEffect(.regular, in: .rect(cornerRadius: 16))
                            
                            if !vm.cities.isEmpty {
                                VStack(spacing: 0) {
                                    ForEach(vm.cities) { city in
                                        Button {
                                            selectedCity = city
                                            vm.searchText = ""      // clears text, which closes the dropdown
                                        } label: {
                                            VStack(alignment: .leading, spacing: 2) {
                                                Text(city.name).bold()
                                                Text([city.admin1, city.country].compactMap { $0 }
                                                    .joined(separator: ", "))
                                                .font(.caption)
                                                .foregroundStyle(.secondary)
                                            }
                                            .frame(maxWidth: .infinity, alignment: .leading)
                                            .padding(12)
                                            .contentShape(Rectangle())   // whole row is tappable
                                        }
                                        .buttonStyle(.plain)
                                        
                                        if city.id != vm.cities.last?.id {
                                            Divider()
                                        }
                                    }
                                }
                                .glassEffect(.regular, in: .rect(cornerRadius: 16))
                                .transition(.opacity.combined(with: .move(edge: .top)))
                            }
                        }
                        .padding(.horizontal)
                        .animation(.spring, value: vm.cities.count)
                    }
                    .overlay(alignment: .center) {
                        if let message = errorMessage ?? vm.errorMessage {
                            ZStack {
                                // dim the screen behind the card
                                Color.black.opacity(0.25)
                                    .ignoresSafeArea()
                                    .onTapGesture { clearErrors() }

                                VStack(spacing: 16) {
                                    Image(systemName: "exclamationmark.triangle.fill")
                                        .font(.largeTitle)
                                        .foregroundStyle(.orange)

                                    Text(message)
                                        .multilineTextAlignment(.center)

                                    Button("OK") { clearErrors() }
                                        .bold()
                                        .frame(maxWidth: .infinity)
                                        .frame(height: 44)
                                        .glassEffect()
                                }
                                .padding(24)
                                .frame(maxWidth: 300)
                                .glassEffect(.regular, in: .rect(cornerRadius: 24))
                            }
                                                    }
                    }
                    .navigationTitle("New Trip")
                    .task(id: vm.searchText) {
                        do {
                            try await Task.sleep(for: .milliseconds(500))
                            await vm.searchCity()
                        } catch is CancellationError {
                            // user kept typing: not a real error
                        } catch {
                            vm.errorMessage = error.localizedDescription
                        }
                    }
                    .onChange(of: startDate) {
                        // keep the end date valid if the start moves past it
                        if endDate < startDate { endDate = startDate }
                    }
                    .sheet(isPresented: $showStartPicker) {
                        NavigationStack {
                            DatePicker("Start date", selection: $startDate, displayedComponents: .date)
                                .datePickerStyle(.graphical)
                                .padding()
                                .navigationTitle("Start date")
                                .navigationBarTitleDisplayMode(.inline)
                                .toolbar {
                                    ToolbarItem(placement: .confirmationAction) {
                                        Button("Done") { showStartPicker = false }
                                    }
                                }
                        }
                        .presentationDetents([.medium])
                    }
                    .sheet(isPresented: $showEndPicker) {
                        NavigationStack {
                            DatePicker("End date", selection: $endDate, in: startDate..., displayedComponents: .date)
                                .datePickerStyle(.graphical)
                                .padding()
                                .navigationTitle("End date")
                                .navigationBarTitleDisplayMode(.inline)
                                .toolbar {
                                    ToolbarItem(placement: .confirmationAction) {
                                        Button("Done") { showEndPicker = false }
                                    }
                                }
                            
                        }
                        .presentationDetents([.medium])
                    }
                    .safeAreaInset(edge: .bottom) {
                        Button {
                            saveTrip()
                        } label: {
                            Text("Save trip")
                                .bold()
                                .foregroundStyle(.white)
                                .frame(maxWidth: .infinity)
                                .frame(height: 55)
                                .background(Color(red: 0.12, green: 0.18, blue: 0.38),
                                            in: RoundedRectangle(cornerRadius: 16))
                            
                                
                        }
                        .padding()
                    }
                    
                }
    }
        
    func saveTrip(){
        
        if let city = selectedCity,let budget = budget,budget > 0{
            let trip = Trip(latitude: city.latitude, longitude: city.longitude, startDate: startDate, endDate: endDate, destination: city.name, budget: budget)
            
                modelContext.insert(trip)
                
            do{
                try modelContext.save()
                dismiss()
            }catch{
                errorMessage = "Trip couldn't be saved"
            }
            
        }
        else{
            errorMessage = "Please select city or enter budget"
        }
            
        
        
        
        
        
    }
    func clearErrors() {
        errorMessage = nil
        vm.errorMessage = nil
    }
    
        func formattedField(title: String) -> some View{
            Text(title)
                .bold()
                .frame(maxWidth: .infinity,alignment: .leading)
                .foregroundStyle(.secondary)
                .padding(.horizontal)
                .padding()
                .frame(height: 55)
                .glassEffect(.regular, in: .rect(cornerRadius: 20))
                .overlay(RoundedRectangle(cornerRadius: 20).strokeBorder(.white.opacity(0.3), lineWidth: 1))
            //
            //            .clipShape(RoundedRectangle(cornerRadius: 20))
            //            .shadow(color: .black.opacity(0.04), radius: 5, x: 0, y: 1)    // tight contact shadow
            //            .shadow(color: .black.opacity(0.06), radius: 12, x: 0, y: 6)   // soft spread
        }
    
}

#Preview {
    AddTripView()
        .modelContainer(for: Trip.self, inMemory: true)
        //.preferredColorScheme(.dark)
}
