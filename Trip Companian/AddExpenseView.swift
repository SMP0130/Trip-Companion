//
//  AddExpenseView.swift
//  Trip Companian
//
//  Created by Patel Smit on 23/12/26.
//
import SwiftData
import SwiftUI

struct AddExpenseView: View {
    let trip : Trip
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext)private var modelContext
    @State private var selectedCategory: ExpenseCategory = .food
    @State private var amount :Double?
    @State private var selectedCurrency: Currency = .aed
    @State private var rate : Double?
    var inrAmount :Double?{
        guard let amount,let rate else{
            return nil
        }
        return amount * rate
    }
    @State var errorMessage : String?
    
    var body: some View {
        NavigationStack{
            ZStack{
                LinearGradient(
                    colors: [Color(red: 0.12, green: 0.18, blue: 0.38),   // deep blue
                             Color(red: 0.20, green: 0.14, blue: 0.40)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
                
                VStack(alignment: .leading){
                    Text("Add Expense")
                        .font(.largeTitle)
                        .bold()
                        .foregroundStyle(.white)
                        .padding(.horizontal,35)
                        .padding(.top,30)
                    
                    
                    HStack{
                        TextField("Enter amount", value:$amount,format: .number)
                            .keyboardType(.decimalPad)
                            .foregroundStyle(.black)
                            .frame(maxWidth: .infinity)
                            .frame(height: 25)
                            .padding()
                            .background(.white.opacity(0.8))
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                            .padding(.leading, 20)
                        Picker("Currency", selection: $selectedCurrency) {
                            ForEach(Currency.allCases){ currency in
                                Text(currency.rawValue)
                                    .tag(currency)
                            }
                        }
                        .foregroundStyle(.black)
                        .frame(width: 80)
                        .frame(height: 25)
                        .padding()
                        .background(.white.opacity(0.8))
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                        .padding(.trailing, 20)
                        
                            
                    }
                    
                    if let inramount = inrAmount {
                        Text("≈ \( inramount,format: .currency(code: "INR")) at today's rate")
                            .foregroundStyle(.gray.opacity(0.7))
                            .bold()
                            .padding(.top,8)
                            .padding(.leading,20)
                    }
                    Spacer()
                    ScrollView(.horizontal,showsIndicators: false) {
                        HStack{
                            ForEach(ExpenseCategory.allCases){category in
                                Button{
                                    selectedCategory = category
                                }label: {
                                    Text(category.rawValue.capitalized)
                                        .font(.subheadline)
                                        .padding()
                                        .frame(width: 100)
                                        .background(selectedCategory == category ? .white : .white.opacity(0.1),in: Capsule())
                                    
                                        .foregroundStyle( selectedCategory == category ? .black : .white)
                                }
                                
                            }
                            
                            
                        }
                        .padding(.top,20)
                        .padding(.horizontal,20)
                    }
                    
                    Button{
                        saveExpense()
                        
                    }label: {
                        Text("Save Expense")
                            .frame(maxWidth: .infinity)
                            .frame(height: 55)
                            .foregroundStyle(.black)
                            .bold()
                            .background(.orange.opacity(0.8))
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                            .padding(.horizontal,20)
                    }
                    .padding(.top,20)
                    
                }
                .frame(maxWidth: .infinity,maxHeight: .infinity,alignment: .topLeading)
                
                
                
            }
            .containerBackground(.clear, for: .navigation)
        }
        .task(id: selectedCurrency) {
            await loadRate()
        }
        .overlay {
            if let error = errorMessage{
                ZStack {
                    Color.black.opacity(0.25)
                        .ignoresSafeArea()
                    VStack(spacing: 16){
                        
                        Image(systemName: "exclamationmark.triangle.fill")
                            .font(.largeTitle)
                            .foregroundStyle(.orange)
                        
                        Text(error)
                        
                        Button{
                            errorMessage = nil
                            Task{
                                await loadRate()
                                
                            }
                            
                        }label: {
                            Text("Retry")
                                .frame(maxWidth: .infinity)
                                .frame(height: 55)
                                .foregroundStyle(.black)
                                .background(.white.opacity(0.7),in: RoundedRectangle(cornerRadius: 12))
                            
                        }
                    }
                    .padding(24)
                    .frame(maxWidth: 300)
                    .glassEffect(.regular, in: .rect(cornerRadius: 24))
                }
            }
        }
    }
    func loadRate() async{
        
        rate = nil
        
        do {
            let response = try await APIService().fetchConvertedAmount(currency: selectedCurrency)
            rate = response
        }catch{
            errorMessage = "Couldn't get the converted amount"
        }
    }
    
    func saveExpense(){
        
        if let expenseAmount = amount,expenseAmount > 0{
            
            if let convertedAmount = inrAmount{
                
            let expenseModel = ExpenseModel(amount: expenseAmount, currency: selectedCurrency, inrAmount: convertedAmount, category: selectedCategory)
            
            trip.expenses.append(expenseModel)
            dismiss()
            }else{
                errorMessage = "Exchange rate not loaded yet"
            }
            
            
        }else{
            errorMessage = "Amount cannot be empty"
        }
        
        
    }
}

