import SwiftUI

struct CalculatorView: View {
    @State private var inputText = ""
    @State private var showResults = false

    var ordinalValue: Int { GematriaData.englishOrdinal(inputText) }
    var standardValue: Int { GematriaData.englishStandard(inputText) }
    var hebrewText: String { GematriaData.toHebrew(inputText) }
    var hebrewValue: Int { GematriaData.hebrewValue(hebrewText) }
    var reducedValue: Int { GematriaData.reduceToDigit(ordinalValue) }

    var body: some View {
        NavigationStack {
            ZStack {
                ScrollBackground()

                ScrollView {
                    VStack(spacing: 24) {
                        // Header
                        VStack(spacing: 8) {
                            Text("✡")
                                .font(.system(size: 44))
                                .foregroundColor(Hebrew.gold)

                            Text("Gematria Calculator")
                                .font(.system(size: 24, weight: .light, design: .serif))
                                .foregroundColor(Hebrew.ink)

                            Text("The Ancient Art of Number & Letter")
                                .font(.system(size: 12, weight: .light, design: .serif))
                                .foregroundColor(Hebrew.faint)

                            HebrewDivider().frame(width: 200)
                        }
                        .padding(.top, 20)

                        // Input
                        VStack(alignment: .leading, spacing: 8) {
                            Text("ENTER A WORD OR NAME")
                                .font(.system(size: 11, weight: .medium))
                                .tracking(2)
                                .foregroundColor(Hebrew.gold.opacity(0.6))

                            TextField("Type here...", text: $inputText)
                                .font(.system(size: 24, weight: .light, design: .serif))
                                .foregroundColor(Hebrew.ink)
                                .padding(16)
                                .background(
                                    RoundedRectangle(cornerRadius: 12)
                                        .fill(Hebrew.darkGreen.opacity(0.8))
                                        .overlay(RoundedRectangle(cornerRadius: 12)
                                            .stroke(Hebrew.gold.opacity(0.3), lineWidth: 1))
                                )
                                .autocorrectionDisabled()
                                .onChange(of: inputText) { _, val in
                                    showResults = !val.isEmpty
                                }
                        }

                        if showResults && !inputText.isEmpty {
                            // Hebrew conversion
                            VStack(spacing: 12) {
                                Text("HEBREW TRANSLITERATION")
                                    .font(.system(size: 11, weight: .medium))
                                    .tracking(2)
                                    .foregroundColor(Hebrew.gold.opacity(0.6))

                                Text(hebrewText)
                                    .font(.system(size: 40))
                                    .foregroundColor(Hebrew.goldLight)
                            }
                            .hebrewCard()

                            // Values
                            VStack(spacing: 16) {
                                Text("GEMATRIA VALUES")
                                    .font(.system(size: 11, weight: .medium))
                                    .tracking(2)
                                    .foregroundColor(Hebrew.gold.opacity(0.6))

                                valueRow("English Ordinal", "\(ordinalValue)", "A=1, B=2, C=3...")
                                valueRow("English Standard", "\(standardValue)", "A=6, B=12, C=18...")
                                valueRow("Hebrew Value", "\(hebrewValue)", "Based on Hebrew letters")
                                valueRow("Reduced", "\(reducedValue)", "Single digit root")
                            }
                            .hebrewCard()

                            // Notable match
                            if let notable = GematriaData.notableNumbers[ordinalValue] {
                                VStack(spacing: 8) {
                                    Text("NOTABLE MATCH")
                                        .font(.system(size: 11, weight: .medium))
                                        .tracking(2)
                                        .foregroundColor(Hebrew.emerald)

                                    Text("\(ordinalValue)")
                                        .font(.system(size: 36, weight: .light, design: .serif))
                                        .foregroundColor(Hebrew.goldLight)

                                    Text(notable)
                                        .font(.system(size: 14, weight: .light, design: .serif))
                                        .foregroundColor(Hebrew.ink.opacity(0.8))
                                        .multilineTextAlignment(.center)
                                }
                                .hebrewCard()
                            }

                            if let notable2 = GematriaData.notableNumbers[hebrewValue], hebrewValue != ordinalValue {
                                VStack(spacing: 8) {
                                    Text("HEBREW MATCH")
                                        .font(.system(size: 11, weight: .medium))
                                        .tracking(2)
                                        .foregroundColor(Hebrew.emerald)

                                    Text("\(hebrewValue)")
                                        .font(.system(size: 36, weight: .light, design: .serif))
                                        .foregroundColor(Hebrew.goldLight)

                                    Text(notable2)
                                        .font(.system(size: 14, weight: .light, design: .serif))
                                        .foregroundColor(Hebrew.ink.opacity(0.8))
                                        .multilineTextAlignment(.center)
                                }
                                .hebrewCard()
                            }
                        }

                        // Quick examples
                        VStack(alignment: .leading, spacing: 8) {
                            Text("TRY THESE")
                                .font(.system(size: 11, weight: .medium))
                                .tracking(2)
                                .foregroundColor(Hebrew.gold.opacity(0.6))

                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: 10) {
                                    chip("LOVE"); chip("LIFE"); chip("GOD")
                                    chip("PEACE"); chip("WISDOM"); chip("LIGHT")
                                }
                            }
                        }
                        .hebrewCard()

                        Spacer(minLength: 30)
                    }
                    .padding()
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text("Gematria")
                        .font(.system(size: 17, weight: .light, design: .serif))
                        .foregroundColor(Hebrew.gold)
                }
            }
        }
    }

    private func valueRow(_ label: String, _ value: String, _ note: String) -> some View {
        HStack {
            VStack(alignment: .leading, spacing: 2) {
                Text(label)
                    .font(.system(size: 14, weight: .medium, design: .serif))
                    .foregroundColor(Hebrew.ink)
                Text(note)
                    .font(.system(size: 10, weight: .light))
                    .foregroundColor(Hebrew.faint)
            }
            Spacer()
            Text(value)
                .font(.system(size: 28, weight: .light, design: .serif))
                .foregroundColor(Hebrew.goldLight)
        }
    }

    private func chip(_ text: String) -> some View {
        Button { inputText = text } label: {
            Text(text)
                .font(.system(size: 13, weight: .medium, design: .serif))
                .foregroundColor(Hebrew.gold)
                .padding(.horizontal, 14)
                .padding(.vertical, 8)
                .background(Capsule().stroke(Hebrew.gold.opacity(0.3), lineWidth: 1))
        }
    }
}

#Preview { CalculatorView() }
