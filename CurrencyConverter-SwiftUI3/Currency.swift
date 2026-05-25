
import SwiftUI

enum Currency: Double, CaseIterable, Identifiable{
    case euro = 1
    case euroCent = 100
    case dollar = 1.08
    case dollarCent = 108
    case zloty = 4.18
    case zlotyGrosz = 418
    
    var id: Currency{
        self
    }
    
    var image: ImageResource{
        switch self{
        case .euro:
                .oneeuro
        case .euroCent:
                .oneeurocent
        case .dollar:
                .onedollar
        case .dollarCent:
                .onecent
        case .zloty:
                .onezloty
        case .zlotyGrosz:
                .onegrosz
        }
    }
    
    var name: String{
        switch self{
        case .euro:
            "Euro"
        case .euroCent:
            "Eurocent"
        case .dollar:
            "Dollar"
        case .dollarCent:
            "Cent"
        case .zloty:
            "Zloty"
        case .zlotyGrosz:
            "Grosz"
        }
    
    }
}
