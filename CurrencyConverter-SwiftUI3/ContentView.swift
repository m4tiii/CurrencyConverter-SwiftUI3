//
//  ContentView.swift
//  CurrencyConverter-SwiftUI3
//
//  Created by iMOB15 on 18/05/2026.
//

import SwiftUI

struct ContentView: View {
    @State var showExchangeInfo = false;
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
                            Image(.onezloty)
                                .resizable()
                                .scaledToFit()
                                .frame(height: 25)
                            
                            Text("Zloty")
                                .font(.headline)
                                .foregroundStyle(.white)
                        }
                        Text("For Text Field")
                            .foregroundStyle(.white)
                    }
                    
                    Image(systemName: "equal")
                        .font(.largeTitle)
                        .foregroundStyle(.white)
                        .symbolEffect(.pulse)
                    
                    VStack{
                        HStack{
                            Spacer()
                            
                            Button{
                                showExchangeInfo.toggle()
                            } label: {
                                Image(systemName: "info.circle.fill")
                                    .font(.largeTitle)
                                .foregroundStyle(.white)
                            }
                        }
                        .padding(.trailing)
                    }
                }
            }
        }
    }
}

