//
//  Area.swift
//  NamNam
//
//  Created by Noha Ali Gomaa on 28/12/2025.
//
import Foundation

struct AreaListResponse: Codable {
    let meals: [AreaItem]?
}

struct AreaItem: Codable, Identifiable {
    let strArea: String
    
    var id: String { strArea }
    var name: String { strArea }
    
    // Local image name mapping
    var imageName: String {
        switch strArea.lowercased() {
        case "algerian": return "area_algerian"
        case "australian": return "area_australlian"
        case "argentinian": return "area_argentinian"
            
        case "american": return "area_american"
        case "british": return "area_british"
        case "canadian": return "area_canadian"
        case "chinese": return "area_chinese"
        case "croatian": return "area_croatian"
        case "dutch": return "area_dutch"
        case "egyptian": return "area_egyptian"
        case "filipino": return "area_filipino"
        case "french": return "area_french"
        case "greek": return "area_greek"
        case "indian": return "area_indian"
        case "irish": return "area_irish"
        case "italian": return "area_italian"
        case "jamaican": return "area_jamaican"
        case "japanese": return "area_japanese"
        case "kenyan": return "area_kenyan"
        case "malaysian": return "area_malaysian"
        case "mexican": return "area_mexican"
        case "moroccan": return "area_moroccan"
        case "polish": return "area_polish"
        case "portuguese": return "area_portuguese"
        case "russian": return "area_russian"
        case "spanish": return "area_spanish"
        case "thai": return "area_thai"
        case "tunisian": return "area_tunisian"
        case "turkish": return "area_turkish"
        case "ukrainian": return "area_ukrainian"
        case "vietnamese": return "area_vietnamese"
        default: return "area_placeholder"
        }
    }
    
    // Optional: emoji flag representation
    var emoji: String {
        switch strArea.lowercased() {
        case "american": return "🇺🇸"
        case "british": return "🇬🇧"
        case "canadian": return "🇨🇦"
        case "chinese": return "🇨🇳"
        case "croatian": return "🇭🇷"
        case "dutch": return "🇳🇱"
        case "egyptian": return "🇪🇬"
        case "filipino": return "🇵🇭"
        case "french": return "🇫🇷"
        case "greek": return "🇬🇷"
        case "indian": return "🇮🇳"
        case "irish": return "🇮🇪"
        case "italian": return "🇮🇹"
        case "jamaican": return "🇯🇲"
        case "japanese": return "🇯🇵"
        case "kenyan": return "🇰🇪"
        case "malaysian": return "🇲🇾"
        case "mexican": return "🇲🇽"
        case "moroccan": return "🇲🇦"
        case "polish": return "🇵🇱"
        case "portuguese": return "🇵🇹"
        case "russian": return "🇷🇺"
        case "spanish": return "🇪🇸"
        case "thai": return "🇹🇭"
        case "tunisian": return "🇹🇳"
        case "turkish": return "🇹🇷"
        case "ukrainian": return "🇺🇦"
        case "vietnamese": return "🇻🇳"
        case "argentinian": return "🇦🇷"
        case "australian": return "🇦🇺"
        case "algerian": return "🇩🇿"
        default: return "🌍"
        }
    }
}
