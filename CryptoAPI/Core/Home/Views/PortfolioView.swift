//
//  PortfolioView.swift
//  CryptoAPI
//
//  Created by vansh gupta on 16/11/26.
//

import SwiftUI
import Combine

struct PortfolioView: View {
    
    @Environment(\.presentationMode) var presentationMode
    @EnvironmentObject private var vm: HomeViewModel
    @State private var selectedCoin: CoinModel? = nil
    @State private var quantitytext: String = ""
    @State private var showCheckMark: Bool = false
    
    var body: some View {
        NavigationView {
                    ScrollView {
                        VStack(alignment: .leading, spacing: 0) {
                            SearchBarView(searchText: $vm.searchTexts)
                            coinLogoList
                            
                            if selectedCoin != nil
                            {
                                VStack(spacing: 20) {
                                    HStack {
                                        Text("Current price of \(selectedCoin?.symbol.uppercased() ?? ""):")
                                        Spacer()
                                        Text(selectedCoin?.currentPrice.asCurrencyWith6Decimals() ?? "")
                                    }
                                    Divider()
                                    HStack {
                                        Text("Amount in your portfolio:")
                                        Spacer()
                                        TextField("Ex: 1.4", text: $quantitytext)
                                            .multilineTextAlignment(.trailing)
                                            .keyboardType(.decimalPad)
                                    }
                                    Divider()
                                    HStack {
                                        Text("Current value:")
                                        Spacer()
                                        Text(getCurrentValue().asCurrencyWith2Decimals())
                                    }
                                }
                                .padding()
                                .font(.headline)
                            }
                        }
                    }
                    .navigationTitle("Edit Portfolio")
                    .toolbar(content: {
                        ToolbarItem(placement: .navigationBarLeading) {
                            Button(action: {
                                presentationMode.wrappedValue.dismiss()
                            }, label: {
                                Image(systemName: "xmark")
                                    .font(.headline)
                            })
                        }
                        ToolbarItem(placement: .navigationBarTrailing) {
                            HStack (spacing: 10){
                                Image(systemName: "checkmark")
                                    .opacity(showCheckMark ? 1.0 : 0.0)
                                Button(action: {
                                    saveButtonPressed()
                                }, label: {Text("Save")})
                                .opacity((selectedCoin != nil && selectedCoin?.currentHoldings != Double(quantitytext)) ? 1.0 : 0.0)
                            }
                        }
                    })
                    .onChange(of: vm.searchTexts) { oldValue, newValue in
                        if newValue == " "{
                            removeSeectedCoin()
                        }
                    }
                }
            }
    }

struct PortfolioView_Previews: PreviewProvider {
    static var previews: some View {
        PortfolioView()
            .environmentObject(dev.homeVM)
    }
}

extension PortfolioView {
    
    private var coinLogoList: some View{
        ScrollView(.horizontal,showsIndicators: false) {
            LazyHStack(spacing: 10){
                ForEach( vm.searchTexts.isEmpty ? vm.portfolioCoins : vm.allCoins){ coin in
                    CoinLogoView(coin: coin)
                        .frame(width: 75)
                        .padding(4)
                        .onTapGesture {
                            withAnimation(.easeIn){
                                updateSelectedCoin(coin: coin)
                            }
                        }
                        .background(
                            RoundedRectangle(cornerRadius: 10)
                                .stroke(selectedCoin?.id == coin.id ? Color.theme.green: Color.clear, lineWidth: 1)
                        )
                    
                }
            }
            .padding(.vertical, 4)
            .padding(.leading)
        }
    }
    private func updateSelectedCoin(coin: CoinModel){
        selectedCoin = coin
        
        if let portfolioCoin = vm.portfolioCoins.first(where: {$0.id == coin.id}),
           let amount  = portfolioCoin.currentHoldings {
            quantitytext = "\(amount)"
        }
        else {
            quantitytext = ""
        }
    }
    
    private func getCurrentValue() -> Double {
        if let quantity = Double(quantitytext){
            return quantity * (selectedCoin?.currentPrice ?? 0)
        }
        return 0
    }
    
    private func saveButtonPressed(){
        guard
            let coin = selectedCoin ,
            let amount = Double(quantitytext)
            else { return }
        
        vm.updatePortfolio(coin: coin, amount: amount)
        
        withAnimation(.easeIn){
            showCheckMark = true
            removeSeectedCoin()
        }
        UIApplication.shared.endEditing()
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0){
            withAnimation(.easeOut){
                showCheckMark = false
            }
        }
    }
    
    private func removeSeectedCoin(){
        selectedCoin = nil
        vm.searchTexts = ""
    }
}



