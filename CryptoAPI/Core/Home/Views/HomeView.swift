//
//  HomeView.swift
//  CryptoAPI
//
//  Created by vansh gupta on 04/11/26.
//

import SwiftUI

struct HomeView: View {
    
    @EnvironmentObject private var vm:HomeViewModel
    @State private var showPortfolio: Bool = false //animate right
    @State private var showPortfolioView: Bool = false //new sheet
    @State private var showSettingsView: Bool = false //another one
    @State private var selectedCoin: CoinModel? = nil
    @State private var showDetailView: Bool = false

    
    var body: some View {
        ZStack{
            Color.theme.background
                .ignoresSafeArea()
                .sheet(isPresented: $showPortfolioView, content:{ PortfolioView()
                        .environmentObject(vm )
                })
            
            VStack{
                homeHeader
                
                HomeStatsView(showPortfolio: $showPortfolio)
                
                SearchBarView(searchText: $vm.searchTexts)
                
                columnTitles
                
                if !showPortfolio{
                    allCoinsList
                    .transition(.move(edge: .leading ))
                }
                if showPortfolio{
                    portfolioCoinsList
                    .transition(.move(edge: .trailing ))
                }
                Spacer(minLength: 0)
            }
            .sheet(isPresented: $showSettingsView) {
                SettingsView()
            }
        }
        .background(
            NavigationLink(destination: DetailLoadingView(coin: $selectedCoin), isActive: $showDetailView, label: {EmptyView()})
        )
    }
}


#Preview {
    NavigationView {
        HomeView()
            .navigationBarHidden(true)
    }
    .environmentObject(DeveloperPreview.instance.homeVM)
}

extension HomeView {
    private var homeHeader: some View{
        HStack {
                    CircleButtonView(iconName: showPortfolio ? "plus" : "info")
                        .animation(.none, value: showPortfolio)
                        .onTapGesture {
                            if showPortfolio{
                                showPortfolioView.toggle()
                            }else{
                                showSettingsView.toggle()
                            }
                        }
                        .background(
                            CircleButtonAnimationView(animate: $showPortfolio)
                        )
                    
                    Spacer()
                    
                    Text(showPortfolio ? "Portfolio" : "Live Prices")
                        .font(.headline)
                        .fontWeight(.heavy)
                        .foregroundColor(Color.theme.accent)
                        .animation(.none, value: showPortfolio)
                    
                    Spacer()
                    
                    CircleButtonView(iconName: "chevron.right")
                        .rotationEffect(Angle(degrees: showPortfolio ? 180 : 0))
                        .onTapGesture {
                            withAnimation(.spring()) {
                                showPortfolio.toggle()
                            }
                        }
                }
                .padding(.horizontal)
    }
    private var allCoinsList: some View{
        List{
            ForEach(vm.allCoins) { coin in
                CoinRowView(coin: coin, showHoldingsColumn: false)
                    .onTapGesture {
                        segue(coin: coin)
                    }
            }
        }
        .listStyle(PlainListStyle())
    }
    private var portfolioCoinsList: some View{
        List{
            ForEach(vm.portfolioCoins) { coin in
                CoinRowView(coin: coin, showHoldingsColumn: true)
                    .onTapGesture {
                        segue(coin: coin)
                    }
            }
        }
        .listStyle(PlainListStyle())
    }
    
    private func segue(coin: CoinModel){
        selectedCoin = coin
        showDetailView.toggle()
    }
    private var columnTitles: some View {
        HStack {
            HStack(spacing: 4) {
                        Text("Coin")
                        Image(systemName: "chevron.down")
                            .opacity((vm.sortOption == .rank || vm.sortOption == .rankReversed) ? 1.0 : 0.0)
                            .rotationEffect(Angle(degrees: vm.sortOption == .rank ? 0 : 180))
                    }
                    .onTapGesture {
                        withAnimation(.default) {
                            vm.sortOption = vm.sortOption == .rank ? .rankReversed : .rank
                        }
                    }
            Spacer()
            if showPortfolio {
                        HStack(spacing: 4) {
                            Text("Holdings")
                            Image(systemName: "chevron.down")
                                .opacity((vm.sortOption == .holdings || vm.sortOption == .holdingsReversed) ? 1.0 : 0.0)
                                .rotationEffect(Angle(degrees: vm.sortOption == .holdings ? 0 : 180))
                        }
                        .onTapGesture {
                            withAnimation(.default) {
                                vm.sortOption = vm.sortOption == .holdings ? .holdingsReversed : .holdings
                            }
                        }
                    }
                    HStack(spacing: 4) {
                        Text("Price")
                        Image(systemName: "chevron.down")
                            .opacity((vm.sortOption == .price || vm.sortOption == .priceReversed) ? 1.0 : 0.0)
                            .rotationEffect(Angle(degrees: vm.sortOption == .price ? 0 : 180))
                    }
                    .containerRelativeFrame(.horizontal, alignment: .trailing) { width, _ in
                        width / 3.5
                    }
                    .onTapGesture {
                        withAnimation(.default) {
                            vm.sortOption = vm.sortOption == .price ? .priceReversed : .price
                        }
                    }
            Button(action: {
                withAnimation(.linear(duration: 2.0)) {
                    vm.reloadData()
                }
            }, label: {
            Image(systemName: "goforward")
            })
            .rotationEffect(Angle(degrees: vm.isLoading ? 360 : 0), anchor: .center)
        }
        .font(.caption)
        .foregroundColor(Color.theme.secondaryText)
        .padding(.horizontal)
    }
}
