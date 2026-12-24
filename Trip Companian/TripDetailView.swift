//
//  TripDetailView.swift
//  Trip Companian
//
//  Created by Patel Smit on 22/12/26.
//

import SwiftUI
import SwiftData

struct TripDetailView: View {
    let trip : Trip
    @State var weatherReport : DailyWeather?
    @State var errorMessage : String?
    @State private var showSheet = false
    @Environment(\.modelContext)private var modelContext
    var body: some View {
            ZStack(alignment: .top){
                
                LinearGradient(
                    colors: [Color.cyan.opacity(0.7), Color.blue.opacity(0.6), Color.indigo.opacity(0.85)],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()
                
                
                ScrollView {
                    VStack(alignment: .leading,spacing: -12) {
                        if let weathers = weatherReport{
                            ScrollView(.horizontal){
                                HStack{
                                    ForEach(weathers.days){day in
                                        VStack(alignment: .leading) {
                                            HStack {
                                                Text(day.date, format: .dateTime.weekday())
                                                Image(systemName: day.condition.symbolName)
                                                    .symbolRenderingMode(.multicolor)
                                            }
                                            Text(String(format: "%.0f° C",day.maxTemp))
                                        }
                                        .padding()
                                        .frame(width: 100, height: 75)
                                        .background(.black.opacity(0.8))
                                        .foregroundStyle(.white)
                                        .clipShape(RoundedRectangle(cornerRadius: 10))
                                        
                                    }
                                }
                                .padding()
                            }
                        }
                        else{
                            if errorMessage != nil {
                                VStack{
                                    Text("Couldn't load weather")
                                    Button("Retry"){
                                        errorMessage = nil
                                        Task{
                                            do {
                                                let response = try await APIService().fetchWeather(latitude: trip.latitude, longitude: trip.longitude)
                                                weatherReport = response
                                            }catch{
                                                errorMessage = error.localizedDescription
                                            }
                                        }
                                    }
                                }
                                .frame(maxWidth: .infinity)
                                
                            }
                            else{
                                ProgressView()
                                    .frame(width: 100, height: 75)
                            }
                            
                        }
                        
                        VStack(alignment: .leading, spacing: 20) {
                            HStack {
                                Text("Spend")
                                    .bold()
                                    .foregroundStyle(.secondary)
                                Spacer()
                                Text(trip.totalSpent, format: .currency(code: "INR")).bold()
                                Text("/ \(trip.budget, format: .currency(code: "INR"))")
                                    .foregroundStyle(.secondary)
                            }
                            
                            ProgressView(value: trip.progress)
                                .tint(trip.isOverBudget ? .red : .blue)
                                .scaleEffect(y: 3)
                        }
                        .padding()
                        .background(.white, in: RoundedRectangle(cornerRadius: 16))
                        .padding(.horizontal)
                        .padding(.top,20)
                        .padding(.bottom,20)
                        
                        
                        
                        HStack {
                            Text("Expense")
                                .font(.title2)
                                .bold()
                                .padding()
                            Spacer()
                            
                            Button{
                                showSheet = true
                            }label: {
                                Image(systemName: "plus")
                                    .foregroundStyle(.black)
                                    .bold()
                                    .padding()
                                
                                
                            }
                        }
                        
                        VStack(spacing: 0 ) {
                            if trip.expenses.isEmpty{
                                VStack(alignment: .center){
                                    Text("No expense yet. Press + to add one")
                                        .foregroundStyle(.black)
                                        .bold()
                                        .padding()
                                }
                                .frame(maxWidth: .infinity, maxHeight: .infinity)
                                
                                .background(.white,in: RoundedRectangle(cornerRadius: 12))
                                .padding()
                            }
                            else {
                                VStack {
                                    ForEach(trip.expenses){expense in
                                        HStack {
                                            Text(expense.category.rawValue.capitalized)
                                                .foregroundStyle(.white)
                                                .bold()
                                                .padding(.vertical)
                                                .frame(width: 100)
                                                .background(Color(red: 0.12, green: 0.18, blue: 0.38).opacity(0.9))
                                                .clipShape(RoundedRectangle(cornerRadius: 12))
                                            Spacer()
                                            VStack(alignment: .trailing){
                                                Text("-\(expense.inrAmount,format: .currency(code: "INR"))")
                                                    .bold()
                                                    .font(.title3)
                                                    .foregroundStyle(.red.opacity(0.8))
                                                Text("\(expense.currency.rawValue) \(String(format: "%.2f",expense.amount))")
                                                    .font(.caption)
                                                    .bold()
                                                    .foregroundStyle(.secondary)
                                            }
                                            .padding()
                                        }
                                        .contextMenu{
                                            Button("Delete",systemImage: "trash",role: .destructive){
                                                trip.expenses.removeAll { $0.id == expense.id } 
                                                modelContext.delete(expense)
                                            }
                                        }
                                        .padding(.leading)
                                        if expense.id != trip.expenses.last?.id {
                                            Rectangle()
                                                .fill(.gray.opacity(0.5))
                                                .frame(height: 1)
                                                .padding(.horizontal)         // inset so it doesn't touch the card edges
                                        }
                                    }
                                }
                                .background(.white, in: RoundedRectangle(cornerRadius: 16))
                                .padding(.horizontal)
                            }
                            
                        }
                    }
                }
            }
            .task{
                do {
                    let response = try await APIService().fetchWeather(latitude: trip.latitude, longitude: trip.longitude)
                    weatherReport = response
                }catch{
                    errorMessage = error.localizedDescription
                }
            }
            .navigationTitle("\(trip.destination)")
            .sheet(isPresented: $showSheet) {
                AddExpenseView(trip: trip)
                    .presentationDetents([.medium])
                    
                    
            }
    }
}

#Preview {
    let container = try! ModelContainer(
        for: Trip.self,
        configurations: ModelConfiguration(isStoredInMemoryOnly: true)
    )
    let trip = Trip.samples[0]               // Dubai
    container.mainContext.insert(trip)
    //

    return NavigationStack {                 // so the title and back button show
        TripDetailView(trip: trip)
    }
    .modelContainer(container)
}
