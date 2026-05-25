
import SwiftUI

struct ExchangeInfo: View {
    @Environment(\.dismiss) var dismiss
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
                ExchangeRate(leftImage: .oneeuro, text: "1 Euro = 100 Eurocents", rightImage: .oneeurocent)
                ExchangeRate(leftImage: .onedollar, text: "1 Dollar = 100 Cents", rightImage: .onecent)
                ExchangeRate(leftImage: .onezloty, text: "1 Zloty = 100 Grosz", rightImage: .onegrosz)
                ExchangeRate(leftImage: .oneeuro, text: "1 Euro = 1.08 Dollar", rightImage: .onedollar)
                ExchangeRate(leftImage: .oneeuro, text: "1 Euro = 4.18 Zloty", rightImage: .onezloty)
                Button("Done"){
                    dismiss()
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
