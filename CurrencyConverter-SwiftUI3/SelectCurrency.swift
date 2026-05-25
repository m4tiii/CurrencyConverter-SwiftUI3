import SwiftUI

struct SelectCurrency: View {
    @Environment(\.dismiss) var dismiss
    var body: some View {
        ZStack{
            //Parchment background image
            
            Image(.paper)
                .resizable()
                .ignoresSafeArea()
                .background(.brown)
            VStack{
                //Text
                Text("Select the currency you are starting with:")
                    .fontWeight(.bold)
                
                //TODO: Currency icons
                
                LazyVGrid(columns: [GridItem(), GridItem(), GridItem()], content: {
                    ForEach(Currency.allCases){
                        currency in CurrencyIcon(currencyImage: currency.image, currencyName: currency.name)
                    }
                })
                
                //Text
                Text("Select the currency you would like to convert to:")
                    .fontWeight(.bold)
                
                //TODO: Currency icons
                
                //DoneButton
                
                Button("Done"){
                    dismiss()
                }
                .buttonStyle(.borderedProminent)
                .tint(.green)
                .font(.largeTitle)
                .padding()
            }
            .foregroundStyle(.white)
            .padding()
            .multilineTextAlignment(.center)
        }
    }
}

#Preview {
    SelectCurrency()
}
