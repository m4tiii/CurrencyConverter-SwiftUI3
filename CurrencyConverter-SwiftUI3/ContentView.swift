//
//  ContentView.swift
//  CurrencyConverter-SwiftUI3
//
//  Created by iMOB15 on 18/05/2026.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        ZStack{
            Image(.background)
                .resizable()
                .ignoresSafeArea()
            VStack{
                Image(.appMain)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 200)
                
                Text("Currency Exchange")
                    .font(.largeTitle)
                    .foregroundStyle(.white)
                HStack{
                    VStack{
                        HStack{
                            
                        }
                    }
                    VStack{
                        HStack{
                            
                        }
                    }
                }
            }
        }
    }
}

