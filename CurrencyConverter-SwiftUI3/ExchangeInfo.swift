
import SwiftUI

struct ExchangeInfo: View {
    var body: some View {
        ZStack{
            Image(.paper)
                .resizable()
                .ignoresSafeArea()
                .background(.green)
                .opacity(0.7)
            
            VStack{
                // Title text
                Text("Exchange Rates")
                    .font(.largeTitle)
                    .tracking(3)
                
                //Description text
                Text("Here at the Currency Conventer made by Mateusz Rokitowski, I am happy to offer you a place where you can exchange all the known currencies in the entire world... that I have implemented (so maybe not all of them). Below is a simple guide to our currency exchange rates:")
                    .font(.title2)
                    .padding()
                
                //Exchange Rates
                HStack{
                    //Left Currency Image
                    Image(.onedollar)
                        .resizable()
                        .scaledToFit()
                        .frame(height: 33)
                    
                    //Exchange rate text
                    Text("1 Dollar = 100 Cents")
                    
                    //Right Currency Image
                    Image(.onecent)
                        .resizable()
                        .scaledToFit()
                        .frame(height: 33)
                }
                Button("Done"){
                    
                }
                .buttonStyle(.borderedProminent)
                .tint(.green)
                .font(.largeTitle)
                .padding()
                .foregroundStyle(.white)
            }
            .foregroundStyle(.white)
        }
    }
}

#Preview {
    ExchangeInfo()
}
