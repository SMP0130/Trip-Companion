//
//  TripListView.swift
//  Trip Companian
//
//  Created by Patel Smit on 19/12/26.
//

import SwiftUI
import SwiftData

struct TripListView: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var trips : [Trip]
    @State private var isShowAddTrip = false
    
    var body: some View {
        NavigationStack{
            
            ZStack(alignment: .top){
                
                LinearGradient(colors: [Color.teal.opacity(0.6), Color.blue.opacity(0.5), Color.indigo.opacity(0.6)], startPoint: .topTrailing, endPoint: .bottomLeading)
                    .ignoresSafeArea()
                
                
                
                VStack {
                    if trips.isEmpty{
                        ContentUnavailableView("No trips yet", systemImage: "airplane.departure",description: Text("Tap + to add your first trip"))
                    }
                    else {
                        List{
                            ForEach(trips){trip in
                                NavigationLink {
                                    TripDetailView(trip: trip)
                                    
                                }label: {
                                    HStack {
                                        
                                        
                                        
                                        
                                        VStack(alignment: .leading) {
                                            Text(trip.destination)
                                                .bold()
                                                .font(.title2)
                                            HStack {
                                                if trip.startDate <= trip.endDate {
                                                    Text((trip.startDate..<trip.endDate).formatted(.interval.day().month(.abbreviated)))
                                                }
                                                Text("*")
                                                Text(trip.countdownText)
                                            }
                                            
                                            Text(trip.budget,format: .currency(code: "INR"))
                                        }
                                        
                                        Spacer()
                                        
                                        ZStack{
                                            Circle()
                                                .stroke(.gray.opacity(0.2),lineWidth: 6)
                                            
                                            Circle()
                                                .trim(from: 0, to: trip.progress)
                                                .stroke(trip.isOverBudget ? .red : .blue,style: StrokeStyle(lineWidth: 6,lineCap: .square))
                                                .rotationEffect(.degrees(-90))
                                            
                                            Text("\(Int(trip.progress * 100))%")
                                                .font(.caption2.bold())
                                        }
                                        .frame(width: 50,height: 50)
                                    }
                                }
                                .listRowSeparator(.visible)
                                .listRowSeparatorTint(.gray.opacity(0.5))
                                .alignmentGuide(.listRowSeparatorLeading) { _ in 0}
                            }
                            .onDelete(perform: deleteTrip)
                            
                        }
                        .scrollContentBackground(.hidden)
                        
                        Text("Swipe left to delete")
                            .foregroundStyle(.secondary)
                        Spacer()
                        
                    }                }
            }
                
                .navigationTitle("My Trips")
                .toolbar{
                    ToolbarItem(placement: .topBarTrailing) {
                        Button{
                            isShowAddTrip = true
                        }label: {
                            Image(systemName: "plus")
                        }
                    }
                }
                .sheet(isPresented: $isShowAddTrip) {
                    AddTripView()
                }
            }
        
    }
    
    func deleteTrip(at offSets:   IndexSet){
        for index in offSets{
            modelContext.delete(trips[index])
        }
        
    }
}

#Preview {
    let container = try! ModelContainer(
        for: Trip.self,
        configurations: ModelConfiguration(isStoredInMemoryOnly: true)
    )
    for trip in Trip.samples {
        container.mainContext.insert(trip)
    }
    return TripListView()
        .modelContainer(container)
}
