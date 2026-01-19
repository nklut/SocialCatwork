import SwiftUI

final class AppStyle {
    
    static let shared = AppStyle()
    private init() {}
    
    // Fonts
    let labelFont = Font.system(size: 24, weight: .bold)
    let mainHeaderFont = Font.system(size: 22, weight: .bold)
    let subHeaderFont = Font.system(size: 20, weight: .semibold)
    let textFont = Font.system(size: 16, weight: .regular)
    let highlightedTextFont = Font.system(size: 16, weight: .semibold)
    
    // Colors
    let colors = [Color.cyan, Color.indigo, Color.mint]
    let itemBackground = Color.cyan.opacity(0.15)
}
