import Foundation

struct GematriaData {
    // Hebrew alphabet with gematria values
    static let hebrew: [(letter: String, name: String, value: Int, english: String)] = [
        ("א", "Aleph", 1, "A"), ("ב", "Bet", 2, "B"), ("ג", "Gimel", 3, "G"),
        ("ד", "Dalet", 4, "D"), ("ה", "He", 5, "H"), ("ו", "Vav", 6, "V/W"),
        ("ז", "Zayin", 7, "Z"), ("ח", "Chet", 8, "Ch"), ("ט", "Tet", 9, "T"),
        ("י", "Yod", 10, "Y"), ("כ", "Kaf", 20, "K"), ("ל", "Lamed", 30, "L"),
        ("מ", "Mem", 40, "M"), ("נ", "Nun", 50, "N"), ("ס", "Samekh", 60, "S"),
        ("ע", "Ayin", 70, "O"), ("פ", "Pe", 80, "P"), ("צ", "Tsade", 90, "Ts"),
        ("ק", "Qof", 100, "Q"), ("ר", "Resh", 200, "R"), ("ש", "Shin", 300, "Sh"),
        ("ת", "Tav", 400, "T"),
    ]

    // English simple gematria (A=1, B=2, ...)
    static func englishOrdinal(_ text: String) -> Int {
        text.uppercased().compactMap { c -> Int? in
            guard let ascii = c.asciiValue, ascii >= 65, ascii <= 90 else { return nil }
            return Int(ascii) - 64
        }.reduce(0, +)
    }

    // English standard gematria (A=6, B=12, ...)
    static func englishStandard(_ text: String) -> Int {
        englishOrdinal(text) * 6
    }

    // Hebrew gematria
    static func hebrewValue(_ text: String) -> Int {
        text.compactMap { c -> Int? in
            hebrew.first(where: { $0.letter == String(c) })?.value
        }.reduce(0, +)
    }

    // English to Hebrew transliteration mapping
    static let englishToHebrew: [(english: String, hebrew: String)] = [
        ("A", "א"), ("B", "ב"), ("C", "כ"), ("D", "ד"), ("E", "ה"),
        ("F", "פ"), ("G", "ג"), ("H", "ה"), ("I", "י"), ("J", "י"),
        ("K", "כ"), ("L", "ל"), ("M", "מ"), ("N", "נ"), ("O", "ע"),
        ("P", "פ"), ("Q", "ק"), ("R", "ר"), ("S", "ס"), ("T", "ת"),
        ("U", "ו"), ("V", "ו"), ("W", "ו"), ("X", "כס"), ("Y", "י"),
        ("Z", "ז"),
    ]

    static func toHebrew(_ text: String) -> String {
        text.uppercased().compactMap { c in
            englishToHebrew.first(where: { $0.english == String(c) })?.hebrew ?? String(c)
        }.joined()
    }

    // Reduce to single digit
    static func reduceToDigit(_ num: Int) -> Int {
        var n = num
        while n > 9 && n != 11 && n != 22 && n != 33 {
            n = String(n).compactMap { $0.wholeNumberValue }.reduce(0, +)
        }
        return n
    }

    // Notable numbers
    static let notableNumbers: [Int: String] = [
        1: "Unity, Beginning — Keter (Crown)",
        7: "Perfection, Completion — Seven days of creation",
        10: "Divine completeness — Ten Sefirot",
        12: "Authority — Twelve tribes of Israel",
        13: "Love (Ahavah) — אהבה = 1+5+2+5",
        18: "Life (Chai) — חי = 8+10",
        26: "YHVH — יהוה = 10+5+6+5",
        36: "Twice Chai — Double life",
        40: "Trial, Testing — 40 days in the desert",
        72: "The 72 Names of God",
        86: "Elohim — אלהים",
        112: "YHVH Elohim combined",
        137: "Kabbalah — קבלה",
        216: "Gevurah — 6×6×6, the 216-letter Name",
        314: "Shaddai — שדי (Almighty)",
        358: "Mashiach (Messiah) — משיח",
        541: "Israel — ישראל",
        666: "Sorath (Solar demon in Kabbalah)",
        777: "The flaming sword through the Tree of Life",
        888: "Jesus in Greek gematria (Iesous)",
    ]
}
