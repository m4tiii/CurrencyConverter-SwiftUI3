//
//  ContentView.swift
//  CurrencyConverter-SwiftUI3
//
//  Created by iMOB15 on 18/05/2026.
//

import SwiftUI

struct ContentView: View {
    @State var showExchangeInfo = false;
    @State var leftAmount = ""
    @State var rightAmount = ""
    var body: some View {
        ZStack{
            //TODO: Add background image
            
            Image(.background)
                .resizable()
                .ignoresSafeArea()

            VStack{
                //TODO: App Main Image View
                Image(.appMain)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 200)
                
                //TODO: Currency Exchange Text
                Text("Currency Exchange")
                    .font(.largeTitle)
                    .foregroundStyle(.white)
                
                //Currency Exchange Section
                
                HStack{
                    //Left Conversion Section
                    
                    VStack{
                        //Currency
                        
                        HStack{
                            //TODO: Currency image
                            Image(.onezloty)
                                .resizable()
                                .scaledToFit()
                                .frame(height: 35)
                            
                            //TODO: Currency Text
                            Text("Zloty")
                                .font(.headline)
                                .foregroundStyle(.white)
                        }
                        .padding(.bottom, -5)
                        
                        //TODO: Text Field
                        TextField("Amount", text: $leftAmount)
                            .textFieldStyle(.roundedBorder)
                    }
                    
                    //TODO: Equal sign
                    
                    Image(systemName: "equal")
                        .font(.largeTitle)
                        .foregroundStyle(.white)
                        .symbolEffect(.pulse)
                    
                    
                    //Right conversion section
                    
                    VStack{
                        //Currency
                        
                        HStack{
                            //TODO: Currency Text
                            
                            Text("Euro")
                                .font(.headline)
                                .foregroundStyle(.white)
                            
                            //TODO: Currency image
                            Image(.oneeuro)
                                .resizable()
                                .scaledToFit()
                                .frame(height: 35)
                            
                            
                        }
                        .padding(.bottom, -5)
                        
                        //TODO: TextField
                        
                        TextField("Amount", text: $rightAmount)
                            .textFieldStyle(.roundedBorder)

                    }
                }
                .padding()
                .background(.black.opacity(0.5))
                .clipShape(.capsule)
                
                Spacer()
                //TODO: Info button
                
                HStack{
                    Spacer()
                    
                    Button{
                        showExchangeInfo.toggle()
                    } label: {
                        Image(systemName: "info.circle.fill")
                            .font(.largeTitle)
                            .foregroundStyle(.white)
                    }
                    .padding(.trailing)
                }
            }
            .sheet(isPresented: $showExchangeInfo){
                ExchangeInfo()
            }
        }
    }
}


