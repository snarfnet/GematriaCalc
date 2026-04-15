import SwiftUI

struct AlphabetView: View {
    let columns = [GridItem(.adaptive(minimum: 85))]

    var body: some View {
        NavigationStack {
            ZStack {
                ScrollBackground()

                ScrollView {
                    VStack(spacing: 20) {
                        VStack(spacing: 8) {
                            Text("Hebrew Alphabet")
                                .font(.system(size: 20, weight: .light, design: .serif))
                                .foregroundColor(Hebrew.ink)
                            Text("22 Letters & Their Values")
                                .font(.system(size: 12, weight: .light))
                                .foregroundColor(Hebrew.faint)
                            HebrewDivider().frame(width: 200)
                        }.padding(.top, 16)

                        LazyVGrid(columns: columns, spacing: 12) {
                            ForEach(Array(GematriaData.hebrew.enumerated()), id: \.offset) { _, letter in
                                VStack(spacing: 6) {
                                    Text(letter.letter)
                                        .font(.system(size: 36))
                                        .foregroundColor(Hebrew.goldLight)
                                    Text(letter.name)
                                        .font(.system(size: 12, weight: .medium, design: .serif))
                                        .foregroundColor(Hebrew.ink)
                                    Text("\(letter.value)")
                                        .font(.system(size: 14, weight: .light))
                                        .foregroundColor(Hebrew.emerald)
                                    Text(letter.english)
                                        .font(.system(size: 10, weight: .light))
                                        .foregroundColor(Hebrew.faint)
                                }
                                .frame(minWidth: 85, minHeight: 100)
                                .hebrewCard()
                            }
                        }.padding(.horizontal, 8)

                        VStack(spacing: 4) {
                            HebrewDivider().frame(width: 150)
                            Text("Values: Units (1-9), Tens (10-90), Hundreds (100-400)")
                                .font(.system(size: 10, weight: .light))
                                .foregroundColor(Hebrew.faint.opacity(0.5))
                        }.padding(.bottom, 30)
                    }.padding()
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text("Alphabet")
                        .font(.system(size: 17, weight: .light, design: .serif))
                        .foregroundColor(Hebrew.gold)
                }
            }
        }
    }
}

#Preview { AlphabetView() }
