//
//  CryptoAPIApp.swift
//  CryptoAPI
//
//  Created by vansh gupta on 04/11/26.
//

import SwiftUI

@main
struct CryptoAPIApp: App {
    
    @StateObject private var vm = HomeViewModel()
    @State private var showLaunchView: Bool = true
    
    init() {
            UINavigationBar.appearance().largeTitleTextAttributes = [.foregroundColor : UIColor(Color.theme.accent)]
            UINavigationBar.appearance().titleTextAttributes = [.foregroundColor : UIColor(Color.theme.accent)]
        }
    
    var body: some Scene {
            WindowGroup {
                ZStack{
                    NavigationView{
                        HomeView()
                            .navigationBarHidden(true)
                    }
                    .navigationViewStyle(StackNavigationViewStyle())
                    .environmentObject(vm)
                    ZStack{
                        if(showLaunchView){
                            LaunchView(showLaunchView: $showLaunchView)
                                .transition(.move(edge: .leading))
                        }
                    }
                    .zIndex(2.0)
            }
        }
    }
}
