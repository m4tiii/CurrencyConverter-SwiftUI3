import SwiftUI

struct CurrencyIcon: View {
    let currencyImage: ImageResource
    let currencyName: String
    var body: some View {
        
        //Currency icons
        
        ZStack(alignment: .bottom){
            //currency image
            Image(currencyImage)
                .resizable()
                .scaledToFit()
            
            //Currency name
            
            Text(currencyName)
                .padding(3)
                .font(.caption)
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .background(.green.opacity(0.75))
        }
        .padding(3)
        .frame(width: 100, height: 100)
        .background(.green)
        .clipShape(.rect(cornerRadius: 25))
        
    }
}

#Preview {
    CurrencyIcon(currencyImage: .oneeuro, currencyName: "Euro")
}
