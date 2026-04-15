import SwiftUI

struct NotableView: View {
    var sortedNumbers: [(key: Int, value: String)] {
        GematriaData.notableNumbers.sorted { $0.key < $1.key }
    }

    var body: some View {
        NavigationStack {
            ZStack {
                ScrollBackground()

                ScrollView {
                    VStack(spacing: 20) {
                        VStack(spacing: 8) {
                            Text("Notable Numbers")
                                .font(.system(size: 20, weight: .light, design: .serif))
                                .foregroundColor(Hebrew.ink)
                            Text("Sacred Values in Gematria")
                                .font(.system(size: 12, weight: .light))
                                .foregroundColor(Hebrew.faint)
                            HebrewDivider().frame(width: 200)
                        }.padding(.top, 16)

                        ForEach(sortedNumbers, id: \.key) { num in
                            HStack(spacing: 16) {
                                Text("\(num.key)")
                                    .font(.system(size: 28, weight: .light, design: .serif))
                                    .foregroundColor(Hebrew.goldLight)
                                    .frame(width: 70, alignment: .trailing)

                                Text(num.value)
                                    .font(.system(size: 14, weight: .light, design: .serif))
                                    .foregroundColor(Hebrew.ink.opacity(0.8))
                                    .lineSpacing(4)

                                Spacer()
                            }
                            .hebrewCard()
                        }

                        VStack(spacing: 4) {
                            HebrewDivider().frame(width: 150)
                            Text("Based on traditional Kabbalistic gematria\nPublic domain sources")
                                .font(.system(size: 9, weight: .light))
                                .foregroundColor(Hebrew.faint.opacity(0.4))
                                .multilineTextAlignment(.center)
                        }.padding(.bottom, 30)
                    }.padding()
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text("Numbers")
                        .font(.system(size: 17, weight: .light, design: .serif))
                        .foregroundColor(Hebrew.gold)
                }
            }
        }
    }
}

#Preview { NotableView() }
