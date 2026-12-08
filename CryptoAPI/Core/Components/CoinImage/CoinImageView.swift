//
//  CoinImageView.swift
//  CryptoAPI
//
//  Created by vansh gupta on 05/11/26.
//

import SwiftUI
import Combine

struct CoinImageView: View {
    
    @StateObject var vm: CoinImageViewModel
    
    init(coin: CoinModel){
        _vm = StateObject(wrappedValue: CoinImageViewModel(coin: coin))
    }
    
    var body: some View {
        ZStack {
            if let image = vm.image {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFit()
            } else if vm.isLoading {
                ProgressView()
            } else {
                Image(systemName: "questionmark")
                    .foregroundColor(Color.theme.secondaryText)
            }
        }
    }
}

#Preview {
    NavigationView {
        CoinImageView(coin: DeveloperPreview.instance.coin)
    }
}
