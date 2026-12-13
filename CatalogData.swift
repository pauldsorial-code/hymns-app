import Foundation

struct HymnCollection: Identifiable, Hashable {
    let id: String
    let name: String
    let moalemIds: [String]
}

enum CatalogData {
    static let collections: [HymnCollection] = [
        HymnCollection(id: "coptic-hymns", name: "Coptic Hymns", moalemIds: ["ibrahim-ayad", "gad-lewis", "bola-mounir", "zaher-endrawis"]),
        HymnCollection(id: "arabic-hymns", name: "Arabic Hymns", moalemIds: ["boles-malak"]),
        HymnCollection(id: "english-hymns", name: "English Hymns", moalemIds: ["michael-atalla"])
    ]

    static let moalemeen: [Moalem] = [
        Moalem(id: "ibrahim-ayad", name: "Mlm. Ibrahim Ayad", initials: "IA", photoURL: "https://static.wixstatic.com/media/a41b13_94da2b58b02c41e291c3a8678571b6a1~mv2.jpg/v1/crop/x_0,y_159,w_782,h_782/fill/w_438,h_438,al_c,q_80,usm_0.66_1.00_0.01,enc_avif,quality_auto/IMG_2127_edited.jpg"),
        Moalem(id: "gad-lewis", name: "Mlm. Gad Lewis", initials: "GL", photoURL: "https://static.wixstatic.com/media/a41b13_7782f1a3df724ab7a79a9cfd44bad5b2~mv2.jpg/v1/crop/x_0,y_60,w_337,h_337/fill/w_438,h_438,al_c,lg_1,q_80,enc_avif,quality_auto/IMG_1921_edited.jpg"),
        Moalem(id: "bola-mounir", name: "Mlm. Bola Mounir", initials: "BM", photoURL: "https://yt3.googleusercontent.com/tshCQzkVUb38DQw-ZftOTJRAK6NQ_Di5tb-83mPEJGZrjzp3X8pqwLkR4AYnmuhpftubhnJS3w=s900-c-k-c0x00ffffff-no-rj"),
        Moalem(id: "zaher-endrawis", name: "Mlm. Zaher Endrawis", initials: "ZE", photoURL: "https://yt3.googleusercontent.com/fwuNDfDUiUXFNs__l9z99uciq6bFAWTf8QjDxicdH5G3MQQRgOc-Ybpy1U5W4X8tNJplhK4uvQ=s900-c-k-c0x00ffffff-no-rj"),
        Moalem(id: "boles-malak", name: "Deacon Boles Malak", initials: "DB", photoURL: "https://yt3.googleusercontent.com/NA0tAonPnWjL4GCUss039XIi0UtYqbsniJzFEIQDw2r7UjyUDtD8y_MDw6oy61RYcCp_rWXcqvM=s900-c-k-c0x00ffffff-no-rj"),
        Moalem(id: "michael-atalla", name: "Mlm. Michael Atalla", initials: "MA", photoURL: "media/moalemeen/michael-atalla.jpeg")
    ]

    static func liturgySubSections(prefix: String, liturgyName: String) -> [LiturgicalSection] {
        [
            LiturgicalSection(
                id: "\(prefix)-offering",
                title: "Offering of the Lamb",
                icon: "flame",
                children: [],
                starterHymns: [
                    StarterHymn(id: "\(prefix)-alleluia-fai", title: "Alleluya Fai Pe Pi-ehoou", copticTitle: "Ⲁⲗⲗⲏⲗⲟⲩⲓⲁ ⲫⲁⲓ ⲡⲉ ⲡⲓⲉ̀ϩⲟⲟⲩ", tune: "Annual", lyrics: "Alleluya, Alleluya, Alleluya, Alleluya. Fai pe pi-ehoou eta Epchois thamiof...", hazzatNotes: "Steady annual opening; keep breath even before 'thamiof'."),
                    StarterHymn(id: "\(prefix)-sotis", title: "Sotis Amen", copticTitle: "Ⲥⲱⲑⲓⲥ Ⲁ̀ⲙⲏⲛ", tune: "Annual", lyrics: "Sotis Amen. Ke to epnevmati sou...", hazzatNotes: "Clear articulation on 'Sotis' before the procession.")
                ]
            ),
            LiturgicalSection(
                id: "\(prefix)-word",
                title: "Liturgy of the Word",
                icon: "book.closed",
                children: [],
                starterHymns: [
                    StarterHymn(id: "\(prefix)-tenen", title: "Tenen (Hymn of the Censer)", copticTitle: "Ⲧⲁⲓϣⲟⲩⲣⲏ", tune: "Annual", lyrics: "Tai shouri ennoub enkatharos...", hazzatNotes: "Smooth stepwise descent on 'enkatharos'."),
                    StarterHymn(id: "\(prefix)-hiten", title: "Hiten Ni-presvia", copticTitle: "Ϩⲓⲧⲉⲛ ⲛⲓⲡ̀ⲣⲉⲥⲃⲓⲁ", tune: "Annual", lyrics: "Hiten ni-presvia ente ti-Theotokos ethouab Maria...", hazzatNotes: "Keep the refrain cadence consistent across each saint's verse."),
                    StarterHymn(id: "\(prefix)-agios", title: "Agios (Trisagion)", copticTitle: "Ⲁⲅⲓⲟⲥ ⲟ̀ Ⲑⲉⲟⲥ", tune: "Annual", lyrics: "Agios o Theos, Agios Ischyros, Agios Athanatos...", hazzatNotes: "Observe the gentle rise on 'O ek Parthenou gennetheis'.")
                ]
            ),
            LiturgicalSection(
                id: "\(prefix)-believers",
                title: "Liturgy of the Believers",
                icon: "sparkles",
                children: [],
                starterHymns: [
                    StarterHymn(id: "\(prefix)-aspezesthe", title: "Aspazesthe (Reconciliation Response)", copticTitle: "Ⲁⲥⲡⲁⲍⲉⲥⲑⲉ", tune: liturgyName, lyrics: "Aspazesthe allelous en filemati agio...", hazzatNotes: "Maintain solemn pace during the Kiss of Peace."),
                    StarterHymn(id: "\(prefix)-amen-amen", title: "Amen Amen Amen (Ton Thanaton)", copticTitle: "Ⲁ̀ⲙⲏⲛ ⲁ̀ⲙⲏⲛ ⲁ̀ⲙⲏⲛ", tune: liturgyName, lyrics: "Amen, Amen, Amen. Ton thanaton sou Kyrie katangellomen...", hazzatNotes: "Match the priest's pitch on the Institution Narrative response.")
                ]
            ),
            LiturgicalSection(
                id: "\(prefix)-distribution",
                title: "Distribution",
                icon: "music.note",
                children: [],
                starterHymns: [
                    StarterHymn(id: "\(prefix)-psalm150", title: "Psalm 150 (Smou Epnouti)", copticTitle: "Ⲥ̀ⲙⲟⲩ ⲉ̀ⲫ̀ⲛⲟⲩϯ", tune: "Annual", lyrics: "Alleluya. Smou Epnouti khen nefe-thouab terou...", hazzatNotes: "Keep 'Alleluya' bright and unified with the cymbals."),
                    StarterHymn(id: "\(prefix)-pi-oik", title: "Pi-oik Ente Ep-onkh", copticTitle: "Ⲡⲓⲱⲓⲕ ⲛ̀ⲧⲉ ⲡ̀ⲱⲛϧ", tune: "Annual", lyrics: "Pi-oik ente ep-onkh etaf-i epeset evol khen etfe...", hazzatNotes: "Gentle phrasing on 'evol khen etfe'.")
                ]
            )
        ]
    }

    static let sectionTree: [LiturgicalSection] = [
        LiturgicalSection(
            id: "deacon-responses",
            title: "Deacon Responses",
            icon: "person.wave.2",
            children: [],
            starterHymns: [
                StarterHymn(id: "deacon-prosevksasthe", title: "Prosevksasthe (Stand for Prayer)", copticTitle: "Ⲡ̀ⲣⲟⲥⲉⲩⲝⲁⲥⲑⲉ", tune: "Annual", lyrics: "Epi prosevchi stathete.", hazzatNotes: "Clear, resonant projection with steady final vowel."),
                StarterHymn(id: "deacon-pauline", title: "Pauline Epistle Introduction", copticTitle: "Ⲡⲁⲩⲗⲟⲥ ⲫ̀ⲃⲱⲕ", tune: "Annual", lyrics: "Pavlos evok em-Penchois Isos Pikhristos...", hazzatNotes: "Pause slightly after 'Pikhristos' before continuing."),
                StarterHymn(id: "deacon-litanies", title: "Litanies (Peace, Fathers, Assemblies)", copticTitle: "Ⲧⲱⲃϩ ⲉ̀ϫⲉⲛ", tune: "Annual", lyrics: "Tovh ejen ti-hirini ente ti-oui emmavats...", hazzatNotes: "Keep each litany cadence uniform.")
            ]
        ),
        LiturgicalSection(
            id: "liturgy-responses",
            title: "Liturgy Responses",
            icon: "building.columns",
            children: [
                LiturgicalSection(id: "st-basil", title: "St. Basil", icon: "book", children: liturgySubSections(prefix: "basil", liturgyName: "St. Basil"), starterHymns: []),
                LiturgicalSection(id: "st-gregory", title: "St. Gregory", icon: "book", children: liturgySubSections(prefix: "gregory", liturgyName: "St. Gregory"), starterHymns: []),
                LiturgicalSection(id: "st-cyril", title: "St. Cyril", icon: "book", children: liturgySubSections(prefix: "cyril", liturgyName: "St. Cyril"), starterHymns: []),
                LiturgicalSection(
                    id: "raising-of-incense",
                    title: "Raising of Incense",
                    icon: "cloud",
                    children: [
                        LiturgicalSection(
                            id: "incense-matins",
                            title: "Matins",
                            icon: "sunrise",
                            children: [],
                            starterHymns: [
                                StarterHymn(id: "matins-efnouti-nai-nan", title: "Efnouti Nai Nan (Have Mercy on Us)", copticTitle: "Ⲫ̀ⲛⲟⲩϯ ⲛⲁⲓ ⲛⲁⲛ", tune: "Annual", lyrics: "Efnouti nai nan, ek-ethosh en-ou-nai nan...", hazzatNotes: "Keep the refrain smooth and unhurried."),
                                StarterHymn(id: "matins-doxology", title: "Morning Doxology (Aripsalin)", copticTitle: "Ⲁ̀ⲣⲓⲯⲁⲗⲓⲛ", tune: "Annual", lyrics: "Aripsalin e-pen-nouti, je ouran em-makarios...", hazzatNotes: "Standard Adam/Watos doxology cadence.")
                            ]
                        ),
                        LiturgicalSection(
                            id: "incense-vespers",
                            title: "Vespers",
                            icon: "sunset",
                            children: [],
                            starterHymns: [
                                StarterHymn(id: "vespers-shere-ne", title: "Shere Ne Maria", copticTitle: "Ⲭⲉⲣⲉ ⲛⲉ Ⲙⲁⲣⲓⲁ", tune: "Annual", lyrics: "Shere ne Maria ti-echrompi ethnesos...", hazzatNotes: "Warm, reflective evening cadence."),
                                StarterHymn(id: "vespers-doxology", title: "Vespers Doxology", copticTitle: "Ⲇⲟⲝⲟⲗⲟⲅⲓⲁ", tune: "Annual", lyrics: "Ten-ousht emmok o Pikhristos...", hazzatNotes: "Match the evening incense mode.")
                            ]
                        )
                    ],
                    starterHymns: []
                )
            ],
            starterHymns: []
        ),
        LiturgicalSection(
            id: "tasbeha",
            title: "Tasbeha",
            icon: "moon.stars",
            children: [
                LiturgicalSection(
                    id: "tasbeha-vesper",
                    title: "Vesper Praises",
                    icon: "sunset",
                    children: [],
                    starterHymns: [
                        StarterHymn(id: "vesper-psali", title: "Vesper Psali", copticTitle: "Ⲯⲁⲗⲓ ⲛ̀ⲣⲟⲩϩⲓ", tune: "Annual", lyrics: "Ari-hymnin em-Epchois...", hazzatNotes: "Maintain brisk, joyful psali rhythm.")
                    ]
                ),
                LiturgicalSection(
                    id: "tasbeha-midnight",
                    title: "Midnight Praises",
                    icon: "moon",
                    children: [],
                    starterHymns: [
                        StarterHymn(id: "midnight-ten-thino", title: "Ten-thino (Arise O Children of the Light)", copticTitle: "Ⲧⲉⲛⲑⲏⲛⲟⲩ", tune: "Annual", lyrics: "Ten-thino e-epshoi ni-sheri ente pi-ouwini...", hazzatNotes: "Strong opening call to midnight praise."),
                        StarterHymn(id: "midnight-hoos-1", title: "First Canticle (Asomen To Kyrio)", copticTitle: "Ⲁⲥⲱⲙⲉⲛ ⲧⲱ Ⲕⲩⲣⲓⲱ", tune: "Annual", lyrics: "Tote af-hos enje Moyses nem nen-sheri em-Pisrael...", hazzatNotes: "Keep the verse-to-refrain transition crisp."),
                        StarterHymn(id: "midnight-lobsh", title: "Lobsh of the First Canticle", copticTitle: "Ⲗⲱⲃϣ", tune: "Annual", lyrics: "Enthok gar pe pen-nouti...", hazzatNotes: "Gentle melodic turns at the end of each stanza.")
                    ]
                ),
                LiturgicalSection(
                    id: "tasbeha-morning",
                    title: "Morning Praises",
                    icon: "sun.max",
                    children: [],
                    starterHymns: [
                        StarterHymn(id: "morning-ten-oueh", title: "Ten-oueh Ensok (Morning Doxology)", copticTitle: "Ⲧⲉⲛⲟⲩⲉϩ ⲛ̀ⲥⲱⲕ", tune: "Annual", lyrics: "Ten-oueh ensok khen pen-het terf...", hazzatNotes: "Uplifting morning melody.")
                    ]
                )
            ],
            starterHymns: []
        ),
        LiturgicalSection(
            id: "kiahk-psalmody",
            title: "Kiahk Psalmody",
            icon: "star.fill",
            children: [],
            starterHymns: [
                StarterHymn(id: "kiahk-seven-four", title: "7 & 4 (Kiahk Praise Introduction)", copticTitle: "Ⲡⲓϣⲁϣϥ ⲛⲉⲙ ⲡⲓϥ̀ⲧⲟⲟⲩ", tune: "Kiahk", lyrics: "A-ni-ethnos terou...", hazzatNotes: "Iconic Kiahk tune; sustain the ornamental turns cleanly."),
                StarterHymn(id: "kiahk-tenen-kiahk", title: "Ti-shouri (Kiahk Tune)", copticTitle: "Ⲧⲁⲓϣⲟⲩⲣⲏ ⲛ̀Ⲕⲟⲓⲁϩⲕ", tune: "Kiahk", lyrics: "Tai shouri ennoub enkatharos...", hazzatNotes: "Extended Kiahk melisma on 'shouri' and 'enkatharos'.")
            ]
        ),
        LiturgicalSection(
            id: "feasts",
            title: "Feasts",
            icon: "sun.and.horizon",
            children: [
                LiturgicalSection(
                    id: "minor-feasts",
                    title: "Minor Feasts of the Lord",
                    icon: "sparkle",
                    children: [
                        LiturgicalSection(id: "feast-circumcision", title: "Circumcision", icon: "star", children: [], starterHymns: [
                            StarterHymn(id: "circumcision-praxis", title: "Praxis Response (Circumcision)", copticTitle: "Ⲡ̀ⲣⲁⲝⲓⲥ", tune: "Joyous", lyrics: "Khen pi-ehoou em-mah eshmen...", hazzatNotes: "Joyous festive cadence.")
                        ]),
                        LiturgicalSection(id: "feast-cana", title: "Wedding at Cana of Galilee", icon: "star", children: [], starterHymns: [
                            StarterHymn(id: "cana-gospel", title: "Gospel Response (Cana of Galilee)", copticTitle: "Ⲉⲩⲁⲅⲅⲉⲗⲓⲟⲛ", tune: "Joyous", lyrics: "Pikhristos pen-nouti af-i e-ti-Ghalilea...", hazzatNotes: "Bright joyful phrasing.")
                        ]),
                        LiturgicalSection(id: "feast-presentation", title: "Presentation of the Lord in the Temple", icon: "star", children: [], starterHymns: [
                            StarterHymn(id: "presentation-simeon", title: "Hymn of St. Simeon (Tynou)", copticTitle: "Ϯⲛⲟⲩ", tune: "Joyous", lyrics: "Tynou ek-e-kha pekvok evol...", hazzatNotes: "Warm and triumphant tone.")
                        ]),
                        LiturgicalSection(id: "feast-transfiguration", title: "Transfiguration", icon: "star", children: [], starterHymns: [
                            StarterHymn(id: "transfiguration-gospel", title: "Gospel Response (Transfiguration)", copticTitle: "Ⲙⲉⲧⲁⲙⲟⲣⲫⲱⲥⲓⲥ", tune: "Joyous", lyrics: "Af-shovtf em-pou-emtho evol hijen pi-toou en-Thavor...", hazzatNotes: "Radiant joyous melody.")
                        ])
                    ],
                    starterHymns: []
                ),
                LiturgicalSection(
                    id: "major-feasts",
                    title: "Major Feasts of the Lord",
                    icon: "crown",
                    children: [
                        LiturgicalSection(id: "feast-nativity", title: "Nativity", icon: "star.circle", children: [], starterHymns: [
                            StarterHymn(id: "nativity-iparthenos", title: "I-Parthenos (The Virgin Today)", copticTitle: "Ⲏ̀ Ⲡⲁⲣⲑⲉⲛⲟⲥ", tune: "Joyous", lyrics: "I-Parthenos simeron ton yperousion tikti...", hazzatNotes: "Classic Nativity melisma; support your breath on 'yperousion'."),
                            StarterHymn(id: "nativity-pijinmisi", title: "Pi-jinmisi", copticTitle: "Ⲡⲓϫⲓⲛⲙⲓⲥⲓ", tune: "Joyous", lyrics: "Pi-jinmisi em-Pikhristos...", hazzatNotes: "Joyous annual-festive tune.")
                        ]),
                        LiturgicalSection(id: "feast-resurrection", title: "Resurrection", icon: "star.circle", children: [], starterHymns: [
                            StarterHymn(id: "resurrection-christos-anesti", title: "Khristos Anesti", copticTitle: "Ⲭ̀ⲣⲓⲥⲧⲟⲥ ⲁ̀ⲛⲉⲥⲧⲏ", tune: "Joyous", lyrics: "Khristos anesti ek nekron, thanato thanaton patisas...", hazzatNotes: "Triumphant joyous pace; crisp rhythm on 'thanato thanaton'."),
                            StarterHymn(id: "resurrection-kata-nikhoros", title: "Kata Ni-khoros", copticTitle: "Ⲕⲁⲧⲁ ⲛⲓⲭⲟⲣⲟⲥ", tune: "Joyous", lyrics: "Kata ni-khoros ente ni-aggelos...", hazzatNotes: "Resurrection procession classic.")
                        ]),
                        LiturgicalSection(id: "feast-theophany", title: "Theophany", icon: "star.circle", children: [], starterHymns: [
                            StarterHymn(id: "theophany-oriran", title: "O-riran (Epiphany Hymn)", copticTitle: "Ⲟⲩⲣⲁⲛ", tune: "Joyous", lyrics: "I-ou-foni ef-osh evol hijen ni-moou...", hazzatNotes: "Joyous Theophany cadence.")
                        ]),
                        LiturgicalSection(id: "feast-ascension", title: "Ascension", icon: "star.circle", children: [], starterHymns: [
                            StarterHymn(id: "ascension-afshe-naf", title: "Af-she Naf E-epshoi", copticTitle: "Ⲁϥϣⲉ ⲛⲁϥ ⲉ̀ⲡ̀ϣⲱⲓ", tune: "Joyous", lyrics: "Af-she naf e-epshoi e-ni-fi-oui...", hazzatNotes: "Ascending joyful motif.")
                        ]),
                        LiturgicalSection(id: "feast-pentecost", title: "Pentecost", icon: "star.circle", children: [], starterHymns: [
                            StarterHymn(id: "pentecost-pi-epnevma", title: "Pi-Epnevma Em-Parakliton", copticTitle: "Ⲡⲓⲡ̀ⲛⲉⲩⲙⲁ ⲙ̀Ⲡⲁⲣⲁⲕⲗⲏⲧⲟⲛ", tune: "Joyous", lyrics: "Pi-epnevma em-parakliton etaf-i ejen ni-apostolos...", hazzatNotes: "Festive Pentecost cadence.")
                        ])
                    ],
                    starterHymns: []
                ),
                LiturgicalSection(
                    id: "feasts-mary-angels-saints",
                    title: "Feasts of St. Mary, Angels, and Saints",
                    icon: "heart.circle",
                    children: [],
                    starterHymns: [
                        StarterHymn(id: "saints-shere-ne", title: "Shere Ne Maria (Festive)", copticTitle: "Ⲭⲉⲣⲉ ⲛⲉ Ⲙⲁⲣⲓⲁ", tune: "Joyous", lyrics: "Shere ne Maria...", hazzatNotes: "Festive Marian greeting."),
                        StarterHymn(id: "saints-archangel-michael", title: "Doxology of Archangel Michael", copticTitle: "Ⲙⲓⲭⲁⲏⲗ ⲡ̀ⲁⲣⲭⲱⲛ", tune: "Annual", lyrics: "Mikhael ep-arkhon en-na ni-fi-oui...", hazzatNotes: "Clear accent on 'ep-arkhon'.")
                    ]
                )
            ],
            starterHymns: []
        ),
        LiturgicalSection(
            id: "fasts",
            title: "Fasts",
            icon: "leaf",
            children: [
                LiturgicalSection(id: "fast-great-lent", title: "Great Lent", icon: "leaf.circle", children: [], starterHymns: [
                    StarterHymn(id: "lent-megalou", title: "Megalou (Great Lent Hymn)", copticTitle: "Ⲙⲉⲅⲁⲗⲟⲩ", tune: "Great Lent", lyrics: "Share efnouti ol em-pi-shoni...", hazzatNotes: "Deep, penitent Great Lent mode."),
                    StarterHymn(id: "lent-share-efnouti", title: "Share Efnouti", copticTitle: "Ϣⲁⲣⲉ ⲫ̀ⲛⲟⲩϯ", tune: "Great Lent", lyrics: "Share efnouti ol em-pi-shoni...", hazzatNotes: "Keep tempo contemplative and grounded.")
                ]),
                LiturgicalSection(id: "fast-holy-week", title: "Holy Week (Pascha)", icon: "cross", children: [], starterHymns: [
                    StarterHymn(id: "pascha-thok-te-ti-gom", title: "Thok Te Ti-gom", copticTitle: "Ⲑⲱⲕ ⲧⲉ ϯϫⲟⲙ", tune: "Sad / Pascha", lyrics: "Thok te ti-gom nem pi-o-ou nem pi-esmou nem pi-amahi sha eneh Amen...", hazzatNotes: "Iconic Pascha tune; observe the long weeping melismas carefully."),
                    StarterHymn(id: "pascha-pekethronos", title: "Pek-ethronos", copticTitle: "Ⲡⲉⲕⲑ̀ⲣⲟⲛⲟⲥ", tune: "Sad / Pascha", lyrics: "Pek-ethronos efnouti sha eneh ente pi-eneh...", hazzatNotes: "Great Friday 6th Hour centerpiece.")
                ]),
                LiturgicalSection(id: "fast-nativity", title: "Nativity Fast", icon: "leaf.circle", children: [], starterHymns: [
                    StarterHymn(id: "nativity-fast-kiahk", title: "Nativity Fast Praxis Response", copticTitle: "Ⲡ̀ⲣⲁⲝⲓⲥ", tune: "Kiahk", lyrics: "Shere ne o ti-parthenos...", hazzatNotes: "Warm Kiahk anticipation.")
                ]),
                LiturgicalSection(id: "fast-apostles", title: "Apostles' Fast", icon: "leaf.circle", children: [], starterHymns: [
                    StarterHymn(id: "apostles-fast-ontos", title: "Ontos (Hymn of the Apostles)", copticTitle: "Ⲟⲛⲧⲱⲥ", tune: "Annual", lyrics: "Ontos khen ou-methmi...", hazzatNotes: "Steady liturgical phrasing.")
                ]),
                LiturgicalSection(id: "fast-st-mary", title: "St. Mary's Fast", icon: "leaf.circle", children: [], starterHymns: [
                    StarterHymn(id: "stmary-fast-ti-parth", title: "Ti-Parthenos Maria", copticTitle: "Ϯⲡⲁⲣⲑⲉⲛⲟⲥ Ⲙⲁⲣⲓⲁ", tune: "Annual", lyrics: "Shere ne Maria ti-mav em-Pikhristos...", hazzatNotes: "Devotional Marian tone.")
                ]),
                LiturgicalSection(id: "fast-jonah", title: "Jonah's Fast", icon: "leaf.circle", children: [], starterHymns: [
                    StarterHymn(id: "jonah-fast-ionas", title: "Ionas Pi-eprefitis", copticTitle: "Ⲓⲱⲛⲁⲥ ⲡⲓⲡ̀ⲣⲟⲫⲏⲧⲏⲥ", tune: "Great Lent", lyrics: "Ionas pi-eprefitis af-er shomt en-ehoou...", hazzatNotes: "Uses the Great Lent melodic mode.")
                ]),
                LiturgicalSection(id: "fast-wed-fri", title: "Wednesdays & Fridays", icon: "leaf.circle", children: [], starterHymns: [
                    StarterHymn(id: "wedfri-epouro", title: "Ep-ouro (O King of Peace)", copticTitle: "Ⲡ̀ⲟⲩⲣⲟ", tune: "Annual", lyrics: "Ep-ouro ente ti-hirini moi nan entek-hirini...", hazzatNotes: "Classic annual hymn for fasting days.")
                ])
            ],
            starterHymns: []
        )
    ]

    static func defaultHymns(for moalemId: String) -> [HymnRecord] {
        var result: [HymnRecord] = []
        func walk(_ sections: [LiturgicalSection], trail: [String]) {
            for sec in sections {
                let nextTrail = trail + [sec.title]
                if sec.isLeaf {
                    let pathStr = nextTrail.joined(separator: " › ")
                    for h in sec.starterHymns {
                        result.append(
                            HymnRecord(
                                id: "\(moalemId)::\(h.id)",
                                moalemId: moalemId,
                                sectionPath: pathStr,
                                title: h.title,
                                copticTitle: h.copticTitle,
                                tune: h.tune,
                                lyrics: h.lyrics,
                                hazzatNotes: h.hazzatNotes,
                                referenceAudioFile: h.audioPath
                            )
                        )
                    }
                } else {
                    walk(sec.children, trail: nextTrail)
                }
            }
        }
        walk(sectionTree(for: moalemId), trail: [])
        return result
    }

    static let bolesMalakTree: [LiturgicalSection] = [
        LiturgicalSection(
            id: "deacon-responses",
            title: "Deacon Responses",
            icon: "person.wave.2",
            children: [],
            starterHymns: [
            StarterHymn(id: "bm-deacon-responses-liturgy-aspazesthe-large", title: "Liturgy - Aspazesthe (Large)", copticTitle: "", tune: "Annual", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Deacon Responses/Liturgy - Aspazesthe (Large).mp3"),
            StarterHymn(id: "bm-deacon-responses-liturgy-aspazesthe-small", title: "Liturgy - Aspazesthe (Small)", copticTitle: "", tune: "Annual", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Deacon Responses/Liturgy - Aspazesthe (Small).mp3"),
            StarterHymn(id: "bm-deacon-responses-liturgy-binishti-large", title: "Liturgy - Binishti (Large)", copticTitle: "", tune: "Annual", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Deacon Responses/Liturgy - Binishti (Large).mp3"),
            StarterHymn(id: "bm-deacon-responses-liturgy-binishti-small", title: "Liturgy - Binishti (Small)", copticTitle: "", tune: "Annual", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Deacon Responses/Liturgy - Binishti (Small).mp3"),
            StarterHymn(id: "bm-deacon-responses-liturgy-confession-response-amen-amen-am", title: "Liturgy - Confession Response (Amen Amen Amen Tennahti)", copticTitle: "", tune: "Annual", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Deacon Responses/Liturgy - Confession Response (Amen Amen Amen Tennahti).mp3"),
            StarterHymn(id: "bm-deacon-responses-liturgy-creed-introduction-en-sophia-the", title: "Liturgy - Creed Introduction (En Sophia Theou)", copticTitle: "", tune: "Annual", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Deacon Responses/Liturgy - Creed Introduction (En Sophia Theou).mp3"),
            StarterHymn(id: "bm-deacon-responses-liturgy-epshis", title: "Liturgy - Epshis", copticTitle: "", tune: "Annual", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Deacon Responses/Liturgy - Epshis.mp3"),
            StarterHymn(id: "bm-deacon-responses-liturgy-litany-of-the-clergy", title: "Liturgy - Litany of the Clergy", copticTitle: "", tune: "Annual", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Deacon Responses/Liturgy - Litany of the Clergy.mp3"),
            StarterHymn(id: "bm-deacon-responses-liturgy-litany-of-the-fathers", title: "Liturgy - Litany of the Fathers", copticTitle: "", tune: "Annual", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Deacon Responses/Liturgy - Litany of the Fathers.mp3"),
            StarterHymn(id: "bm-deacon-responses-liturgy-litany-of-the-fruits", title: "Liturgy - Litany of the Fruits", copticTitle: "", tune: "Annual", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Deacon Responses/Liturgy - Litany of the Fruits.mp3"),
            StarterHymn(id: "bm-deacon-responses-liturgy-litany-of-the-oblations-st-basil", title: "Liturgy - Litany of the Oblations (St. Basil)", copticTitle: "", tune: "Annual", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Deacon Responses/Liturgy - Litany of the Oblations (St. Basil).mp3"),
            StarterHymn(id: "bm-deacon-responses-liturgy-litany-of-the-oblations-st-grego", title: "Liturgy - Litany of the Oblations (St. Gregory)", copticTitle: "", tune: "Annual", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Deacon Responses/Liturgy - Litany of the Oblations (St. Gregory).mp3"),
            StarterHymn(id: "bm-deacon-responses-liturgy-litany-of-the-peace", title: "Liturgy - Litany of the Peace", copticTitle: "", tune: "Annual", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Deacon Responses/Liturgy - Litany of the Peace.mp3"),
            StarterHymn(id: "bm-deacon-responses-liturgy-litany-of-the-place", title: "Liturgy - Litany of the Place", copticTitle: "", tune: "Annual", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Deacon Responses/Liturgy - Litany of the Place.mp3"),
            StarterHymn(id: "bm-deacon-responses-liturgy-litany-of-the-seeds", title: "Liturgy - Litany of the Seeds", copticTitle: "", tune: "Annual", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Deacon Responses/Liturgy - Litany of the Seeds.mp3"),
            StarterHymn(id: "bm-deacon-responses-liturgy-litany-of-the-waters", title: "Liturgy - Litany of the Waters", copticTitle: "", tune: "Annual", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Deacon Responses/Liturgy - Litany of the Waters.mp3"),
            StarterHymn(id: "bm-deacon-responses-liturgy-post-commemoration-response-and-", title: "Liturgy - Post-Commemoration Response and Al-Qari'oon", copticTitle: "", tune: "Annual", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Deacon Responses/Liturgy - Post-Commemoration Response and Al-Qari'oon.mp3"),
            StarterHymn(id: "bm-deacon-responses-liturgy-post-lord-s-prayer-tas-kefalas-i", title: "Liturgy - Post-Lord's Prayer (Tas Kefalas Imon and Enophomen)", copticTitle: "", tune: "Annual", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Deacon Responses/Liturgy - Post-Lord's Prayer (Tas Kefalas Imon and Enophomen).mp3"),
            StarterHymn(id: "bm-deacon-responses-liturgy-pre-fraction-response-amen-amen-", title: "Liturgy - Pre-Fraction Response (Amen Amen Prosevksasthe)", copticTitle: "", tune: "Annual", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Deacon Responses/Liturgy - Pre-Fraction Response (Amen Amen Prosevksasthe).mp3"),
            StarterHymn(id: "bm-deacon-responses-liturgy-reconciliation-prayer-response-s", title: "Liturgy - Reconciliation Prayer Response (St. Basil)", copticTitle: "", tune: "Annual", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Deacon Responses/Liturgy - Reconciliation Prayer Response (St. Basil).mp3"),
            StarterHymn(id: "bm-deacon-responses-liturgy-reconciliation-prayer-response-s-21", title: "Liturgy - Reconciliation Prayer Response (St. Gregory)", copticTitle: "", tune: "Annual", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Deacon Responses/Liturgy - Reconciliation Prayer Response (St. Gregory).mp3"),
            StarterHymn(id: "bm-deacon-responses-liturgy-watos-aspasmos-response", title: "Liturgy - Watos Aspasmos Response", copticTitle: "", tune: "Annual", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Deacon Responses/Liturgy - Watos Aspasmos Response.mp3"),
            StarterHymn(id: "bm-deacon-responses-liturgy-worship-god-in-fear-oost-em-efno", title: "Liturgy - Worship God in Fear (Oost Em-Efnouti)", copticTitle: "", tune: "Annual", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Deacon Responses/Liturgy - Worship God in Fear (Oost Em-Efnouti).mp3"),
            StarterHymn(id: "bm-deacon-responses-offering-of-the-lamb-amen-is-patir-large", title: "Offering of the Lamb - Amen Is Patir (Large)", copticTitle: "", tune: "Annual", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Deacon Responses/Offering of the Lamb - Amen Is Patir (Large).mp3"),
            StarterHymn(id: "bm-deacon-responses-offering-of-the-lamb-crosses-and-amen-is", title: "Offering of the Lamb - Crosses and Amen Is Patir (Small)", copticTitle: "", tune: "Annual", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Deacon Responses/Offering of the Lamb - Crosses and Amen Is Patir (Small).mp3"),
            StarterHymn(id: "bm-deacon-responses-offering-of-the-lamb-litany-of-the-oblat", title: "Offering of the Lamb - Litany of the Oblations", copticTitle: "", tune: "Annual", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Deacon Responses/Offering of the Lamb - Litany of the Oblations.mp3"),
            StarterHymn(id: "bm-deacon-responses-vespers-and-matins-conclusion-tas-kefala", title: "Vespers and Matins - Conclusion (Tas Kefalas Imon)", copticTitle: "", tune: "Annual", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Deacon Responses/Vespers and Matins - Conclusion (Tas Kefalas Imon).mp3"),
            StarterHymn(id: "bm-deacon-responses-vespers-and-matins-gospel-litany-respons", title: "Vespers and Matins - Gospel Litany Response", copticTitle: "", tune: "Annual", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Deacon Responses/Vespers and Matins - Gospel Litany Response.mp3"),
            StarterHymn(id: "bm-deacon-responses-vespers-and-matins-litany-of-the-assembl", title: "Vespers and Matins - Litany of the Assemblies", copticTitle: "", tune: "Annual", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Deacon Responses/Vespers and Matins - Litany of the Assemblies.mp3"),
            StarterHymn(id: "bm-deacon-responses-vespers-and-matins-litany-of-the-departe", title: "Vespers and Matins - Litany of the Departed", copticTitle: "", tune: "Annual", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Deacon Responses/Vespers and Matins - Litany of the Departed.mp3"),
            StarterHymn(id: "bm-deacon-responses-vespers-and-matins-litany-of-the-fathers", title: "Vespers and Matins - Litany of the Fathers", copticTitle: "", tune: "Annual", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Deacon Responses/Vespers and Matins - Litany of the Fathers.mp3"),
            StarterHymn(id: "bm-deacon-responses-vespers-and-matins-litany-of-the-fruits", title: "Vespers and Matins - Litany of the Fruits", copticTitle: "", tune: "Annual", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Deacon Responses/Vespers and Matins - Litany of the Fruits.mp3"),
            StarterHymn(id: "bm-deacon-responses-vespers-and-matins-litany-of-the-oblatio", title: "Vespers and Matins - Litany of the Oblations", copticTitle: "", tune: "Annual", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Deacon Responses/Vespers and Matins - Litany of the Oblations.mp3"),
            StarterHymn(id: "bm-deacon-responses-vespers-and-matins-litany-of-the-peace", title: "Vespers and Matins - Litany of the Peace", copticTitle: "", tune: "Annual", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Deacon Responses/Vespers and Matins - Litany of the Peace.mp3"),
            StarterHymn(id: "bm-deacon-responses-vespers-and-matins-litany-of-the-place", title: "Vespers and Matins - Litany of the Place", copticTitle: "", tune: "Annual", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Deacon Responses/Vespers and Matins - Litany of the Place.mp3"),
            StarterHymn(id: "bm-deacon-responses-vespers-and-matins-litany-of-the-seeds", title: "Vespers and Matins - Litany of the Seeds", copticTitle: "", tune: "Annual", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Deacon Responses/Vespers and Matins - Litany of the Seeds.mp3"),
            StarterHymn(id: "bm-deacon-responses-vespers-and-matins-litany-of-the-sick", title: "Vespers and Matins - Litany of the Sick", copticTitle: "", tune: "Annual", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Deacon Responses/Vespers and Matins - Litany of the Sick.mp3"),
            StarterHymn(id: "bm-deacon-responses-vespers-and-matins-litany-of-the-travele", title: "Vespers and Matins - Litany of the Travelers", copticTitle: "", tune: "Annual", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Deacon Responses/Vespers and Matins - Litany of the Travelers.mp3"),
            StarterHymn(id: "bm-deacon-responses-vespers-and-matins-litany-of-the-waters", title: "Vespers and Matins - Litany of the Waters", copticTitle: "", tune: "Annual", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Deacon Responses/Vespers and Matins - Litany of the Waters.mp3"),
            StarterHymn(id: "bm-deacon-responses-vespers-and-matins-prayer-of-thanksgivin", title: "Vespers and Matins - Prayer of Thanksgiving Responses", copticTitle: "", tune: "Annual", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Deacon Responses/Vespers and Matins - Prayer of Thanksgiving Responses.mp3")
        ]
        ),
        LiturgicalSection(
            id: "liturgy-responses",
            title: "Liturgy Responses",
            icon: "building.columns",
            children: [],
            starterHymns: [
            StarterHymn(id: "bm-liturgy-responses-alleluia-offering-of-the-lamb", title: "Alleluia (Offering of the Lamb)", copticTitle: "", tune: "Annual", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Liturgy Responses/Alleluia (Offering of the Lamb).mp3"),
            StarterHymn(id: "bm-liturgy-responses-annual-distribution-psalm-150", title: "Annual Distribution (Psalm 150)", copticTitle: "", tune: "Annual", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Liturgy Responses/Annual Distribution (Psalm 150).mp3"),
            StarterHymn(id: "bm-liturgy-responses-annual-gospel-response", title: "Annual Gospel Response", copticTitle: "", tune: "Annual", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Liturgy Responses/Annual Gospel Response.mp3"),
            StarterHymn(id: "bm-liturgy-responses-conclusion-of-prayers-soti-emmon-amin-es", title: "Conclusion of Prayers (Soti Emmon & Amin Es-eshobi)", copticTitle: "", tune: "Annual", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Liturgy Responses/Conclusion of Prayers (Soti Emmon & Amin Es-eshobi).mp3"),
            StarterHymn(id: "bm-liturgy-responses-hiteni-intercessions", title: "Hiteni (Intercessions)", copticTitle: "", tune: "Annual", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Liturgy Responses/Hiteni (Intercessions).mp3"),
            StarterHymn(id: "bm-liturgy-responses-liturgy-agios-post-agios-institution-res", title: "Liturgy - Agios, Post-Agios & Institution Responses", copticTitle: "", tune: "Annual", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Liturgy Responses/Liturgy - Agios, Post-Agios & Institution Responses.mp3"),
            StarterHymn(id: "bm-liturgy-responses-liturgy-commemoration-fraction-confessio", title: "Liturgy - Commemoration, Fraction & Confession Responses", copticTitle: "", tune: "Annual", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Liturgy Responses/Liturgy - Commemoration, Fraction & Confession Responses.mp3"),
            StarterHymn(id: "bm-liturgy-responses-liturgy-creed-response-ten-osht", title: "Liturgy - Creed Response (Ten-osht)", copticTitle: "", tune: "Annual", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Liturgy Responses/Liturgy - Creed Response (Ten-osht).mp3"),
            StarterHymn(id: "bm-liturgy-responses-liturgy-gregorian-litany-response-beklao", title: "Liturgy - Gregorian Litany Response (Beklaou)", copticTitle: "", tune: "Annual", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Liturgy Responses/Liturgy - Gregorian Litany Response (Beklaou).mp3"),
            StarterHymn(id: "bm-liturgy-responses-liturgy-institution-litanies-responses-s", title: "Liturgy - Institution & Litanies Responses (St. Basil)", copticTitle: "", tune: "Annual", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Liturgy Responses/Liturgy - Institution & Litanies Responses (St. Basil).mp3"),
            StarterHymn(id: "bm-liturgy-responses-liturgy-reconciliation-anaphora-response", title: "Liturgy - Reconciliation & Anaphora Responses (St. Basil)", copticTitle: "", tune: "Annual", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Liturgy Responses/Liturgy - Reconciliation & Anaphora Responses (St. Basil).mp3"),
            StarterHymn(id: "bm-liturgy-responses-liturgy-st-cyril-liturgy-responses-oos-b", title: "Liturgy - St. Cyril Liturgy Responses (Oos Berin)", copticTitle: "", tune: "Annual", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Liturgy Responses/Liturgy - St. Cyril Liturgy Responses (Oos Berin).mp3"),
            StarterHymn(id: "bm-liturgy-responses-ni-savev-tiro-extended", title: "Ni-savev tiro (Extended)", copticTitle: "", tune: "Annual", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Liturgy Responses/Ni-savev tiro (Extended).mp3"),
            StarterHymn(id: "bm-liturgy-responses-offering-of-the-lamb-alleluia-e-e-ekhon-", title: "Offering of the Lamb - Alleluia E-E-Ekhon (Great Lent Weekdays)", copticTitle: "", tune: "Annual", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Liturgy Responses/Offering of the Lamb - Alleluia E-E-Ekhon (Great Lent Weekdays).mp3"),
            StarterHymn(id: "bm-liturgy-responses-offering-of-the-lamb-alleluia-faipepi-sa", title: "Offering of the Lamb - Alleluia Faipepi (Sat, Sun & Feasts)", copticTitle: "", tune: "Annual", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Liturgy Responses/Offering of the Lamb - Alleluia Faipepi (Sat, Sun & Feasts).mp3"),
            StarterHymn(id: "bm-liturgy-responses-offering-of-the-lamb-alleluia-je-evmevi-", title: "Offering of the Lamb - Alleluia Je-evmevi (Weekdays & Fasts)", copticTitle: "", tune: "Annual", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Liturgy Responses/Offering of the Lamb - Alleluia Je-evmevi (Weekdays & Fasts).mp3"),
            StarterHymn(id: "bm-liturgy-responses-offering-of-the-lamb-ni-savev-tiro-in-pr", title: "Offering of the Lamb - Ni-savev tiro (In Presence of Patriarch or Bishop)", copticTitle: "", tune: "Annual", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Liturgy Responses/Offering of the Lamb - Ni-savev tiro (In Presence of Patriarch or Bishop).mp3"),
            StarterHymn(id: "bm-liturgy-responses-pi-ehmot-ghar-in-presence-of-patriarch-o", title: "Pi-ehmot ghar (In Presence of Patriarch or Bishop)", copticTitle: "", tune: "Annual", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Liturgy Responses/Pi-ehmot ghar (In Presence of Patriarch or Bishop).mp3"),
            StarterHymn(id: "bm-liturgy-responses-shere-ne-maria-small-annual-praxis-respo", title: "Shere Ne Maria (Small Annual Praxis Response)", copticTitle: "", tune: "Annual", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Liturgy Responses/Shere Ne Maria (Small Annual Praxis Response).mp3"),
            StarterHymn(id: "bm-liturgy-responses-tai-shori-golden-censer-sat-sun", title: "Tai-shori (Golden Censer - Sat & Sun)", copticTitle: "", tune: "Annual", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Liturgy Responses/Tai-shori (Golden Censer - Sat & Sun).mp3"),
            StarterHymn(id: "bm-liturgy-responses-ten-o-osht-hymn-of-blessing", title: "Ten O'osht (Hymn of Blessing)", copticTitle: "", tune: "Annual", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Liturgy Responses/Ten O'osht (Hymn of Blessing).mp3"),
            StarterHymn(id: "bm-liturgy-responses-ti-shori-golden-censer-wed-fri", title: "Ti-shori (Golden Censer - Wed & Fri)", copticTitle: "", tune: "Annual", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Liturgy Responses/Ti-shori (Golden Censer - Wed & Fri).mp3"),
            StarterHymn(id: "bm-liturgy-responses-trisagion-annual", title: "Trisagion (Annual)", copticTitle: "", tune: "Annual", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Liturgy Responses/Trisagion (Annual).mp3")
        ]
        ),
        LiturgicalSection(
            id: "kiahk-psalmody",
            title: "Kiahk Psalmody",
            icon: "star.fill",
            children: [],
            starterHymns: [
            StarterHymn(id: "bm-kiahk-psalmody-kiahk-1st-3rd-sunday-praxis-response", title: "Kiahk - 1st & 3rd Sunday Praxis Response", copticTitle: "", tune: "Kiahk", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Kiahk Psalmody/Kiahk - 1st & 3rd Sunday Praxis Response.mp3"),
            StarterHymn(id: "bm-kiahk-psalmody-kiahk-1st-adam-aspasmos", title: "Kiahk - 1st Adam Aspasmos", copticTitle: "", tune: "Kiahk", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Kiahk Psalmody/Kiahk - 1st Adam Aspasmos.mp3"),
            StarterHymn(id: "bm-kiahk-psalmody-kiahk-1st-doxology", title: "Kiahk - 1st Doxology", copticTitle: "", tune: "Kiahk", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Kiahk Psalmody/Kiahk - 1st Doxology.mp3"),
            StarterHymn(id: "bm-kiahk-psalmody-kiahk-1st-sunday-gospel-response", title: "Kiahk - 1st Sunday Gospel Response", copticTitle: "", tune: "Kiahk", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Kiahk Psalmody/Kiahk - 1st Sunday Gospel Response.mp3"),
            StarterHymn(id: "bm-kiahk-psalmody-kiahk-1st-watos-aspasmos", title: "Kiahk - 1st Watos Aspasmos", copticTitle: "", tune: "Kiahk", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Kiahk Psalmody/Kiahk - 1st Watos Aspasmos.mp3"),
            StarterHymn(id: "bm-kiahk-psalmody-kiahk-2nd-adam-aspasmos", title: "Kiahk - 2nd Adam Aspasmos", copticTitle: "", tune: "Kiahk", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Kiahk Psalmody/Kiahk - 2nd Adam Aspasmos.mp3"),
            StarterHymn(id: "bm-kiahk-psalmody-kiahk-2nd-doxology-virgin-mary", title: "Kiahk - 2nd Doxology (Virgin Mary)", copticTitle: "", tune: "Kiahk", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Kiahk Psalmody/Kiahk - 2nd Doxology (Virgin Mary).mp3"),
            StarterHymn(id: "bm-kiahk-psalmody-kiahk-2nd-sunday-gospel-response", title: "Kiahk - 2nd Sunday Gospel Response", copticTitle: "", tune: "Kiahk", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Kiahk Psalmody/Kiahk - 2nd Sunday Gospel Response.mp3"),
            StarterHymn(id: "bm-kiahk-psalmody-kiahk-2nd-sunday-praxis-response", title: "Kiahk - 2nd Sunday Praxis Response", copticTitle: "", tune: "Kiahk", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Kiahk Psalmody/Kiahk - 2nd Sunday Praxis Response.mp3"),
            StarterHymn(id: "bm-kiahk-psalmody-kiahk-2nd-watos-aspasmos", title: "Kiahk - 2nd Watos Aspasmos", copticTitle: "", tune: "Kiahk", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Kiahk Psalmody/Kiahk - 2nd Watos Aspasmos.mp3"),
            StarterHymn(id: "bm-kiahk-psalmody-kiahk-3rd-doxology-annunciation-by-gabri", title: "Kiahk - 3rd Doxology (Annunciation by Gabriel)", copticTitle: "", tune: "Kiahk", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Kiahk Psalmody/Kiahk - 3rd Doxology (Annunciation by Gabriel).mp3"),
            StarterHymn(id: "bm-kiahk-psalmody-kiahk-3rd-sunday-gospel-response", title: "Kiahk - 3rd Sunday Gospel Response", copticTitle: "", tune: "Kiahk", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Kiahk Psalmody/Kiahk - 3rd Sunday Gospel Response.mp3"),
            StarterHymn(id: "bm-kiahk-psalmody-kiahk-4th-adam-aspasmos", title: "Kiahk - 4th Adam Aspasmos", copticTitle: "", tune: "Kiahk", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Kiahk Psalmody/Kiahk - 4th Adam Aspasmos.mp3"),
            StarterHymn(id: "bm-kiahk-psalmody-kiahk-4th-doxology-annunciation-and-29-b", title: "Kiahk - 4th Doxology (Annunciation and 29 Baramhat)", copticTitle: "", tune: "Kiahk", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Kiahk Psalmody/Kiahk - 4th Doxology (Annunciation and 29 Baramhat).mp3"),
            StarterHymn(id: "bm-kiahk-psalmody-kiahk-4th-sunday-gospel-response", title: "Kiahk - 4th Sunday Gospel Response", copticTitle: "", tune: "Kiahk", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Kiahk Psalmody/Kiahk - 4th Sunday Gospel Response.mp3"),
            StarterHymn(id: "bm-kiahk-psalmody-kiahk-4th-sunday-praxis-response", title: "Kiahk - 4th Sunday Praxis Response", copticTitle: "", tune: "Kiahk", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Kiahk Psalmody/Kiahk - 4th Sunday Praxis Response.mp3"),
            StarterHymn(id: "bm-kiahk-psalmody-kiahk-5th-doxology-annunciation-to-zecha", title: "Kiahk - 5th Doxology (Annunciation to Zechariah and Mary)", copticTitle: "", tune: "Kiahk", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Kiahk Psalmody/Kiahk - 5th Doxology (Annunciation to Zechariah and Mary).mp3"),
            StarterHymn(id: "bm-kiahk-psalmody-kiahk-6th-doxology-archangel-gabriel", title: "Kiahk - 6th Doxology (Archangel Gabriel)", copticTitle: "", tune: "Kiahk", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Kiahk Psalmody/Kiahk - 6th Doxology (Archangel Gabriel).mp3"),
            StarterHymn(id: "bm-kiahk-psalmody-kiahk-alleluia-and-distribution-psalm-ps", title: "Kiahk - Alleluia and Distribution Psalm (Psalm 150)", copticTitle: "", tune: "Kiahk", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Kiahk Psalmody/Kiahk - Alleluia and Distribution Psalm (Psalm 150).mp3"),
            StarterHymn(id: "bm-kiahk-psalmody-kiahk-alleluia", title: "Kiahk - Alleluia", copticTitle: "", tune: "Kiahk", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Kiahk Psalmody/Kiahk - Alleluia.mp3"),
            StarterHymn(id: "bm-kiahk-psalmody-kiahk-conclusion-of-the-liturgy", title: "Kiahk - Conclusion of the Liturgy", copticTitle: "", tune: "Kiahk", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Kiahk Psalmody/Kiahk - Conclusion of the Liturgy.mp3"),
            StarterHymn(id: "bm-kiahk-psalmody-kiahk-conclusion-of-vespers-and-matins-p", title: "Kiahk - Conclusion of Vespers and Matins Prayers", copticTitle: "", tune: "Kiahk", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Kiahk Psalmody/Kiahk - Conclusion of Vespers and Matins Prayers.mp3"),
            StarterHymn(id: "bm-kiahk-psalmody-kiahk-distribution-psalm-psalm-150", title: "Kiahk - Distribution Psalm (Psalm 150)", copticTitle: "", tune: "Kiahk", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Kiahk Psalmody/Kiahk - Distribution Psalm (Psalm 150).mp3"),
            StarterHymn(id: "bm-kiahk-psalmody-kiahk-ef-embsha-ghar", title: "Kiahk - Ef-embsha Ghar", copticTitle: "", tune: "Kiahk", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Kiahk Psalmody/Kiahk - Ef-embsha Ghar.mp3"),
            StarterHymn(id: "bm-kiahk-psalmody-kiahk-el-mehayer-before-trisagion", title: "Kiahk - El-Mehayer (Before Trisagion)", copticTitle: "", tune: "Kiahk", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Kiahk Psalmody/Kiahk - El-Mehayer (Before Trisagion).mp3"),
            StarterHymn(id: "bm-kiahk-psalmody-kiahk-hiteni-intercessions", title: "Kiahk - Hiteni (Intercessions)", copticTitle: "", tune: "Kiahk", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Kiahk Psalmody/Kiahk - Hiteni (Intercessions).mp3"),
            StarterHymn(id: "bm-kiahk-psalmody-kiahk-introduction-by-h-g-bishop-morcos", title: "Kiahk - Introduction by H.G. Bishop Morcos", copticTitle: "", tune: "Kiahk", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Kiahk Psalmody/Kiahk - Introduction by H.G. Bishop Morcos.mp3"),
            StarterHymn(id: "bm-kiahk-psalmody-kiahk-introduction-to-the-doxologies", title: "Kiahk - Introduction to the Doxologies", copticTitle: "", tune: "Kiahk", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Kiahk Psalmody/Kiahk - Introduction to the Doxologies.mp3"),
            StarterHymn(id: "bm-kiahk-psalmody-kiahk-je-ef-esmaro-ot-intro-to-ef-embsha", title: "Kiahk - Je Ef-esmaro'ot (Intro to Ef-embsha Ghar)", copticTitle: "", tune: "Kiahk", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Kiahk Psalmody/Kiahk - Je Ef-esmaro'ot (Intro to Ef-embsha Ghar).mp3"),
            StarterHymn(id: "bm-kiahk-psalmody-kiahk-marotchasp-in-presence-of-patriarc", title: "Kiahk - Marotchasp (In Presence of Patriarch or Bishop)", copticTitle: "", tune: "Kiahk", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Kiahk Psalmody/Kiahk - Marotchasp (In Presence of Patriarch or Bishop).mp3"),
            StarterHymn(id: "bm-kiahk-psalmody-kiahk-method-of-chanting-the-psalm-1st-s", title: "Kiahk - Method of Chanting the Psalm (1st Sunday)", copticTitle: "", tune: "Kiahk", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Kiahk Psalmody/Kiahk - Method of Chanting the Psalm (1st Sunday).mp3"),
            StarterHymn(id: "bm-kiahk-psalmody-kiahk-morning-bell-verses-arba-el-naqous", title: "Kiahk - Morning Bell Verses (Arba El-Naqous)", copticTitle: "", tune: "Kiahk", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Kiahk Psalmody/Kiahk - Morning Bell Verses (Arba El-Naqous).mp3"),
            StarterHymn(id: "bm-kiahk-psalmody-kiahk-ti-parthenos-mariam", title: "Kiahk - Ti-Parthenos Mariam", copticTitle: "", tune: "Kiahk", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Kiahk Psalmody/Kiahk - Ti-Parthenos Mariam.mp3")
        ]
        ),
        LiturgicalSection(
            id: "feasts",
            title: "Feasts",
            icon: "sun.and.horizon",
            children: [],
            starterHymns: [
            StarterHymn(id: "bm-feasts-apostles-feast-complete-lakkan-rite", title: "Apostles' Feast - Complete Lakkan Rite", copticTitle: "", tune: "Joyous", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Feasts/Apostles' Feast - Complete Lakkan Rite.mp3"),
            StarterHymn(id: "bm-feasts-ep-etjik-evol-feast-of-the-cross-and-pal", title: "Ep-etjik evol (Feast of the Cross and Palm Sunday)", copticTitle: "", tune: "Joyous", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Feasts/Ep-etjik evol (Feast of the Cross and Palm Sunday).mp3"),
            StarterHymn(id: "bm-feasts-nativity-liturgy-psalm-psalm-110", title: "Nativity - Liturgy Psalm (Psalm 110)", copticTitle: "", tune: "Joyous", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Feasts/Nativity - Liturgy Psalm (Psalm 110).mp3"),
            StarterHymn(id: "bm-feasts-nativity-onof-emmo-maria", title: "Nativity - Onof Emmo Maria", copticTitle: "", tune: "Joyous", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Feasts/Nativity - Onof Emmo Maria.mp3")
        ]
        ),
        LiturgicalSection(
            id: "fasts",
            title: "Fasts",
            icon: "leaf",
            children: [
            LiturgicalSection(
                id: "fast-great-lent",
                title: "Great Lent",
                icon: "leaf.circle",
                children: [],
                starterHymns: [
                StarterHymn(id: "bm-great-lent-great-lent-1st-and-2nd-doxologies-sat-an", title: "Great Lent - 1st and 2nd Doxologies (Sat and Sun)", copticTitle: "", tune: "Great Lent", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Great Lent/Great Lent - 1st and 2nd Doxologies (Sat and Sun).mp3"),
                StarterHymn(id: "bm-great-lent-great-lent-3rd-and-4th-doxologies-sat-an", title: "Great Lent - 3rd and 4th Doxologies (Sat and Sun)", copticTitle: "", tune: "Great Lent", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Great Lent/Great Lent - 3rd and 4th Doxologies (Sat and Sun).mp3"),
                StarterHymn(id: "bm-great-lent-great-lent-5th-doxology-and-conclusion-s", title: "Great Lent - 5th Doxology and Conclusion (Sat and Sun)", copticTitle: "", tune: "Great Lent", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Great Lent/Great Lent - 5th Doxology and Conclusion (Sat and Sun).mp3"),
                StarterHymn(id: "bm-great-lent-great-lent-8th-and-9th-stanzas-of-the-th", title: "Great Lent - 8th and 9th Stanzas of the Theotokia", copticTitle: "", tune: "Great Lent", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Great Lent/Great Lent - 8th and 9th Stanzas of the Theotokia.mp3"),
                StarterHymn(id: "bm-great-lent-great-lent-adam-aspasmos", title: "Great Lent - Adam Aspasmos", copticTitle: "", tune: "Great Lent", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Great Lent/Great Lent - Adam Aspasmos.mp3"),
                StarterHymn(id: "bm-great-lent-great-lent-alleluia-e-e-ekhon-weekdays", title: "Great Lent - Alleluia E-E-Ekhon (Weekdays)", copticTitle: "", tune: "Great Lent", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Great Lent/Great Lent - Alleluia E-E-Ekhon (Weekdays).mp3"),
                StarterHymn(id: "bm-great-lent-great-lent-ari-ten-thonti", title: "Great Lent - Ari-ten-thonti", copticTitle: "", tune: "Great Lent", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Great Lent/Great Lent - Ari-ten-thonti.mp3"),
                StarterHymn(id: "bm-great-lent-great-lent-conclusion-of-prayers-sat-and", title: "Great Lent - Conclusion of Prayers (Sat and Sun)", copticTitle: "", tune: "Great Lent", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Great Lent/Great Lent - Conclusion of Prayers (Sat and Sun).mp3"),
                StarterHymn(id: "bm-great-lent-great-lent-conclusion-of-prayers-weekday", title: "Great Lent - Conclusion of Prayers (Weekdays)", copticTitle: "", tune: "Great Lent", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Great Lent/Great Lent - Conclusion of Prayers (Weekdays).mp3"),
                StarterHymn(id: "bm-great-lent-great-lent-conclusion-of-vespers-praises", title: "Great Lent - Conclusion of Vespers Praises", copticTitle: "", tune: "Great Lent", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Great Lent/Great Lent - Conclusion of Vespers Praises.mp3"),
                StarterHymn(id: "bm-great-lent-great-lent-distribution-psalm-sat-and-su", title: "Great Lent - Distribution Psalm (Sat and Sun)", copticTitle: "", tune: "Great Lent", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Great Lent/Great Lent - Distribution Psalm (Sat and Sun).mp3"),
                StarterHymn(id: "bm-great-lent-great-lent-distribution-psalm-weekdays", title: "Great Lent - Distribution Psalm (Weekdays)", copticTitle: "", tune: "Great Lent", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Great Lent/Great Lent - Distribution Psalm (Weekdays).mp3"),
                StarterHymn(id: "bm-great-lent-great-lent-doxologies-weekdays", title: "Great Lent - Doxologies (Weekdays)", copticTitle: "", tune: "Great Lent", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Great Lent/Great Lent - Doxologies (Weekdays).mp3"),
                StarterHymn(id: "bm-great-lent-great-lent-el-mehayer-sat-and-sun", title: "Great Lent - El-Mehayer (Sat and Sun)", copticTitle: "", tune: "Great Lent", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Great Lent/Great Lent - El-Mehayer (Sat and Sun).mp3"),
                StarterHymn(id: "bm-great-lent-great-lent-entho-te-ti-shori-weekdays", title: "Great Lent - Entho Te Ti-shori (Weekdays)", copticTitle: "", tune: "Great Lent", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Great Lent/Great Lent - Entho Te Ti-shori (Weekdays).mp3"),
                StarterHymn(id: "bm-great-lent-great-lent-gospel-response-sat-and-sun", title: "Great Lent - Gospel Response (Sat and Sun)", copticTitle: "", tune: "Great Lent", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Great Lent/Great Lent - Gospel Response (Sat and Sun).mp3"),
                StarterHymn(id: "bm-great-lent-great-lent-gospel-response-for-matins-an", title: "Great Lent - Gospel Response for Matins and Liturgy (Weekdays)", copticTitle: "", tune: "Great Lent", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Great Lent/Great Lent - Gospel Response for Matins and Liturgy (Weekdays).mp3"),
                StarterHymn(id: "bm-great-lent-great-lent-introduction-and-watos-psali", title: "Great Lent - Introduction and Watos Psali", copticTitle: "", tune: "Great Lent", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Great Lent/Great Lent - Introduction and Watos Psali.mp3"),
                StarterHymn(id: "bm-great-lent-great-lent-kyrie-eleison-for-matins-week", title: "Great Lent - Kyrie Eleison for Matins (Weekdays)", copticTitle: "", tune: "Great Lent", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Great Lent/Great Lent - Kyrie Eleison for Matins (Weekdays).mp3"),
                StarterHymn(id: "bm-great-lent-great-lent-lenten-litany-el-tolba-eklino", title: "Great Lent - Lenten Litany (El-Tolba - Eklinomen)", copticTitle: "", tune: "Great Lent", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Great Lent/Great Lent - Lenten Litany (El-Tolba - Eklinomen).mp3"),
                StarterHymn(id: "bm-great-lent-great-lent-lenten-shere-al-sherat", title: "Great Lent - Lenten Shere (Al-Sherat)", copticTitle: "", tune: "Great Lent", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Great Lent/Great Lent - Lenten Shere (Al-Sherat).mp3"),
                StarterHymn(id: "bm-great-lent-great-lent-megalou-sat-and-sun", title: "Great Lent - Megalou (Sat and Sun)", copticTitle: "", tune: "Great Lent", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Great Lent/Great Lent - Megalou (Sat and Sun).mp3"),
                StarterHymn(id: "bm-great-lent-great-lent-morning-bell-verses-sat-and-s", title: "Great Lent - Morning Bell Verses (Sat and Sun)", copticTitle: "", tune: "Great Lent", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Great Lent/Great Lent - Morning Bell Verses (Sat and Sun).mp3"),
                StarterHymn(id: "bm-great-lent-great-lent-nif-senti-weekdays", title: "Great Lent - Nif-senti (Weekdays)", copticTitle: "", tune: "Great Lent", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Great Lent/Great Lent - Nif-senti (Weekdays).mp3"),
                StarterHymn(id: "bm-great-lent-great-lent-o-nishti-sat-and-sun", title: "Great Lent - O-nishti (Sat and Sun)", copticTitle: "", tune: "Great Lent", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Great Lent/Great Lent - O-nishti (Sat and Sun).mp3"),
                StarterHymn(id: "bm-great-lent-great-lent-o-nishti-em-mysterion", title: "Great Lent - O-nishti Em-mysterion", copticTitle: "", tune: "Great Lent", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Great Lent/Great Lent - O-nishti Em-mysterion.mp3"),
                StarterHymn(id: "bm-great-lent-great-lent-pi-mai-romi-weekdays", title: "Great Lent - Pi-mai-romi (Weekdays)", copticTitle: "", tune: "Great Lent", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Great Lent/Great Lent - Pi-mai-romi (Weekdays).mp3"),
                StarterHymn(id: "bm-great-lent-great-lent-praxis-response-sat-and-sun", title: "Great Lent - Praxis Response (Sat and Sun)", copticTitle: "", tune: "Great Lent", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Great Lent/Great Lent - Praxis Response (Sat and Sun).mp3"),
                StarterHymn(id: "bm-great-lent-great-lent-prophecy-introduction-for-mat", title: "Great Lent - Prophecy Introduction for Matins (Weekdays)", copticTitle: "", tune: "Great Lent", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Great Lent/Great Lent - Prophecy Introduction for Matins (Weekdays).mp3"),
                StarterHymn(id: "bm-great-lent-great-lent-share-efnouti-weekdays", title: "Great Lent - Share Efnouti (Weekdays)", copticTitle: "", tune: "Great Lent", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Great Lent/Great Lent - Share Efnouti (Weekdays).mp3"),
                StarterHymn(id: "bm-great-lent-great-lent-the-great-tarh-al-tarh-al-kab", title: "Great Lent - The Great Tarh (Al-Tarh Al-Kabir)", copticTitle: "", tune: "Great Lent", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Great Lent/Great Lent - The Great Tarh (Al-Tarh Al-Kabir).mp3"),
                StarterHymn(id: "bm-great-lent-great-lent-theotokia-coptic-and-arabic-s", title: "Great Lent - Theotokia (Coptic and Arabic Stanzas)", copticTitle: "", tune: "Great Lent", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Great Lent/Great Lent - Theotokia (Coptic and Arabic Stanzas).mp3"),
                StarterHymn(id: "bm-great-lent-great-lent-watos-aspasmos", title: "Great Lent - Watos Aspasmos", copticTitle: "", tune: "Great Lent", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Great Lent/Great Lent - Watos Aspasmos.mp3")
            ]
            ),
            LiturgicalSection(
                id: "fast-holy-week",
                title: "Holy Week (Pascha)",
                icon: "cross",
                children: [],
                starterHymns: [
                StarterHymn(id: "bm-holy-week-covenant-thursday-af-etchnon", title: "Covenant Thursday - Af-etchnon", copticTitle: "", tune: "Sad / Pascha", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Holy Week/Covenant Thursday - Af-etchnon.mp3"),
                StarterHymn(id: "bm-holy-week-covenant-thursday-fai-eta-enf", title: "Covenant Thursday - Fai Eta-enf", copticTitle: "", tune: "Sad / Pascha", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Holy Week/Covenant Thursday - Fai Eta-enf.mp3"),
                StarterHymn(id: "bm-holy-week-covenant-thursday-judas-hymn-coptic-and-", title: "Covenant Thursday - Judas Hymn (Coptic and Arabic)", copticTitle: "", tune: "Sad / Pascha", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Holy Week/Covenant Thursday - Judas Hymn (Coptic and Arabic).mp3"),
                StarterHymn(id: "bm-holy-week-covenant-thursday-order-of-lakkan", title: "Covenant Thursday - Order of Lakkan", copticTitle: "", tune: "Sad / Pascha", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Holy Week/Covenant Thursday - Order of Lakkan.mp3"),
                StarterHymn(id: "bm-holy-week-covenant-thursday-order-of-liturgy", title: "Covenant Thursday - Order of Liturgy", copticTitle: "", tune: "Sad / Pascha", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Holy Week/Covenant Thursday - Order of Liturgy.mp3"),
                StarterHymn(id: "bm-holy-week-covenant-thursday-order-of-matins", title: "Covenant Thursday - Order of Matins", copticTitle: "", tune: "Sad / Pascha", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Holy Week/Covenant Thursday - Order of Matins.mp3"),
                StarterHymn(id: "bm-holy-week-good-friday-6th-hour-pauline-ti-epistoli", title: "Good Friday - 6th Hour Pauline (Ti-epistoli)", copticTitle: "", tune: "Sad / Pascha", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Holy Week/Good Friday - 6th Hour Pauline (Ti-epistoli).mp3"),
                StarterHymn(id: "bm-holy-week-good-friday-6th-hour-stanzas-and-respons", title: "Good Friday - 6th Hour Stanzas and Responses", copticTitle: "", tune: "Sad / Pascha", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Holy Week/Good Friday - 6th Hour Stanzas and Responses.mp3"),
                StarterHymn(id: "bm-holy-week-good-friday-9th-hour-pauline-ethveti-ana", title: "Good Friday - 9th Hour Pauline (Ethveti Anastasis)", copticTitle: "", tune: "Sad / Pascha", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Holy Week/Good Friday - 9th Hour Pauline (Ethveti Anastasis).mp3"),
                StarterHymn(id: "bm-holy-week-good-friday-9th-hour-stanzas-and-respons", title: "Good Friday - 9th Hour Stanzas and Responses", copticTitle: "", tune: "Sad / Pascha", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Holy Week/Good Friday - 9th Hour Stanzas and Responses.mp3"),
                StarterHymn(id: "bm-holy-week-good-friday-faith-of-the-right-hand-thie", title: "Good Friday - Faith of the Right-Hand Thief (Amana)", copticTitle: "", tune: "Sad / Pascha", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Holy Week/Good Friday - Faith of the Right-Hand Thief (Amana).mp3"),
                StarterHymn(id: "bm-holy-week-good-friday-golgotha-12th-hour-conclusio", title: "Good Friday - Golgotha (12th Hour Conclusion)", copticTitle: "", tune: "Sad / Pascha", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Holy Week/Good Friday - Golgotha (12th Hour Conclusion).mp3"),
                StarterHymn(id: "bm-holy-week-good-friday-great-sad-agios", title: "Good Friday - Great Sad Agios", copticTitle: "", tune: "Sad / Pascha", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Holy Week/Good Friday - Great Sad Agios.mp3"),
                StarterHymn(id: "bm-holy-week-good-friday-o-monogenis", title: "Good Friday - O Monogenis", copticTitle: "", tune: "Sad / Pascha", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Holy Week/Good Friday - O Monogenis.mp3"),
                StarterHymn(id: "bm-holy-week-good-friday-order-of-11th-and-12th-hours", title: "Good Friday - Order of 11th and 12th Hours", copticTitle: "", tune: "Sad / Pascha", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Holy Week/Good Friday - Order of 11th and 12th Hours.mp3"),
                StarterHymn(id: "bm-holy-week-good-friday-ti-shori-big-sad", title: "Good Friday - Ti-shori (Big - Sad)", copticTitle: "", tune: "Sad / Pascha", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Holy Week/Good Friday - Ti-shori (Big - Sad).mp3"),
                StarterHymn(id: "bm-holy-week-good-friday-ti-shori-small-sad", title: "Good Friday - Ti-shori (Small - Sad)", copticTitle: "", tune: "Sad / Pascha", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Holy Week/Good Friday - Ti-shori (Small - Sad).mp3"),
                StarterHymn(id: "bm-holy-week-holy-week-conclusion-of-the-hours", title: "Holy Week - Conclusion of the Hours", copticTitle: "", tune: "Sad / Pascha", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Holy Week/Holy Week - Conclusion of the Hours.mp3"),
                StarterHymn(id: "bm-holy-week-holy-week-gospel-coptic-and-arabic", title: "Holy Week - Gospel (Coptic and Arabic)", copticTitle: "", tune: "Sad / Pascha", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Holy Week/Holy Week - Gospel (Coptic and Arabic).mp3"),
                StarterHymn(id: "bm-holy-week-holy-week-intro-and-conclusion-of-the-ta", title: "Holy Week - Intro and Conclusion of the Tarh", copticTitle: "", tune: "Sad / Pascha", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Holy Week/Holy Week - Intro and Conclusion of the Tarh.mp3"),
                StarterHymn(id: "bm-holy-week-holy-week-pascha-praises-thok-te-ti-gom", title: "Holy Week - Pascha Praises (Thok te ti-gom)", copticTitle: "", tune: "Sad / Pascha", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Holy Week/Holy Week - Pascha Praises (Thok te ti-gom).mp3"),
                StarterHymn(id: "bm-holy-week-holy-week-pek-ethronos", title: "Holy Week - Pek-ethronos", copticTitle: "", tune: "Sad / Pascha", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Holy Week/Holy Week - Pek-ethronos.mp3"),
                StarterHymn(id: "bm-holy-week-holy-week-prophecies-intro-and-conclusio", title: "Holy Week - Prophecies, Intro and Conclusion of Homily", copticTitle: "", tune: "Sad / Pascha", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Holy Week/Holy Week - Prophecies, Intro and Conclusion of Homily.mp3"),
                StarterHymn(id: "bm-holy-week-holy-week-sad-praxis-al-ibraksis-al-haza", title: "Holy Week - Sad Praxis (Al-Ibraksis Al-Hazaini)", copticTitle: "", tune: "Sad / Pascha", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Holy Week/Holy Week - Sad Praxis (Al-Ibraksis Al-Hazaini).mp3"),
                StarterHymn(id: "bm-holy-week-holy-week-sad-tai-shori", title: "Holy Week - Sad Tai-shori", copticTitle: "", tune: "Sad / Pascha", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Holy Week/Holy Week - Sad Tai-shori.mp3"),
                StarterHymn(id: "bm-holy-week-palm-sunday-9th-hour-psalm", title: "Palm Sunday - 9th Hour Psalm", copticTitle: "", tune: "Sad / Pascha", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Holy Week/Palm Sunday - 9th Hour Psalm.mp3"),
                StarterHymn(id: "bm-holy-week-palm-sunday-ke-eperto", title: "Palm Sunday - Ke Eperto", copticTitle: "", tune: "Sad / Pascha", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Holy Week/Palm Sunday - Ke Eperto.mp3")
            ]
            ),
            LiturgicalSection(
                id: "fast-joyous-saturday",
                title: "Joyous Saturday",
                icon: "leaf.circle",
                children: [],
                starterHymns: [
                StarterHymn(id: "bm-joyous-saturday-joyous-saturday-al-asbat-twelve-tribes", title: "Joyous Saturday - Al-Asbat (Twelve Tribes)", copticTitle: "", tune: "Joyous Saturday", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Joyous Saturday/Joyous Saturday - Al-Asbat (Twelve Tribes).mp3"),
                StarterHymn(id: "bm-joyous-saturday-joyous-saturday-alleluia-for-book-of-rev", title: "Joyous Saturday - Alleluia for Book of Revelation", copticTitle: "", tune: "Joyous Saturday", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Joyous Saturday/Joyous Saturday - Alleluia for Book of Revelation.mp3"),
                StarterHymn(id: "bm-joyous-saturday-joyous-saturday-anok-pe-pi-koji", title: "Joyous Saturday - Anok Pe Pi-koji", copticTitle: "", tune: "Joyous Saturday", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Joyous Saturday/Joyous Saturday - Anok Pe Pi-koji.mp3"),
                StarterHymn(id: "bm-joyous-saturday-joyous-saturday-doxology", title: "Joyous Saturday - Doxology", copticTitle: "", tune: "Joyous Saturday", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Joyous Saturday/Joyous Saturday - Doxology.mp3"),
                StarterHymn(id: "bm-joyous-saturday-joyous-saturday-fi-ete-ouon", title: "Joyous Saturday - Fi-ete-ouon", copticTitle: "", tune: "Joyous Saturday", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Joyous Saturday/Joyous Saturday - Fi-ete-ouon.mp3"),
                StarterHymn(id: "bm-joyous-saturday-joyous-saturday-hymn-of-the-stones-al-ah", title: "Joyous Saturday - Hymn of the Stones (Al-Ahgar)", copticTitle: "", tune: "Joyous Saturday", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Joyous Saturday/Joyous Saturday - Hymn of the Stones (Al-Ahgar).mp3"),
                StarterHymn(id: "bm-joyous-saturday-joyous-saturday-introduction-by-h-g-bish", title: "Joyous Saturday - Introduction by H.G. Bishop Daniel", copticTitle: "", tune: "Joyous Saturday", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Joyous Saturday/Joyous Saturday - Introduction by H.G. Bishop Daniel.mp3"),
                StarterHymn(id: "bm-joyous-saturday-joyous-saturday-liturgy-adam-aspasmos-an", title: "Joyous Saturday - Liturgy Adam Aspasmos and Distribution", copticTitle: "", tune: "Joyous Saturday", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Joyous Saturday/Joyous Saturday - Liturgy Adam Aspasmos and Distribution.mp3"),
                StarterHymn(id: "bm-joyous-saturday-joyous-saturday-liturgy-alleluia-and-tai", title: "Joyous Saturday - Liturgy Alleluia and Tai-shori", copticTitle: "", tune: "Joyous Saturday", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Joyous Saturday/Joyous Saturday - Liturgy Alleluia and Tai-shori.mp3"),
                StarterHymn(id: "bm-joyous-saturday-joyous-saturday-liturgy-conclusion-of-pr", title: "Joyous Saturday - Liturgy Conclusion of Prayers", copticTitle: "", tune: "Joyous Saturday", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Joyous Saturday/Joyous Saturday - Liturgy Conclusion of Prayers.mp3"),
                StarterHymn(id: "bm-joyous-saturday-joyous-saturday-liturgy-praxis-response", title: "Joyous Saturday - Liturgy Praxis Response", copticTitle: "", tune: "Joyous Saturday", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Joyous Saturday/Joyous Saturday - Liturgy Praxis Response.mp3"),
                StarterHymn(id: "bm-joyous-saturday-joyous-saturday-matins-conclusion-kyrie-", title: "Joyous Saturday - Matins Conclusion (Kyrie Eleison and Canon)", copticTitle: "", tune: "Joyous Saturday", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Joyous Saturday/Joyous Saturday - Matins Conclusion (Kyrie Eleison and Canon).mp3"),
                StarterHymn(id: "bm-joyous-saturday-joyous-saturday-matins-el-mehayer", title: "Joyous Saturday - Matins El-Mehayer", copticTitle: "", tune: "Joyous Saturday", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Joyous Saturday/Joyous Saturday - Matins El-Mehayer.mp3"),
                StarterHymn(id: "bm-joyous-saturday-joyous-saturday-matins-ke-eperto-and-gos", title: "Joyous Saturday - Matins Ke Eperto and Gospel", copticTitle: "", tune: "Joyous Saturday", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Joyous Saturday/Joyous Saturday - Matins Ke Eperto and Gospel.mp3"),
                StarterHymn(id: "bm-joyous-saturday-joyous-saturday-matins-pauline-epistle-e", title: "Joyous Saturday - Matins Pauline Epistle (Esve Ti-anastasis)", copticTitle: "", tune: "Joyous Saturday", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Joyous Saturday/Joyous Saturday - Matins Pauline Epistle (Esve Ti-anastasis).mp3"),
                StarterHymn(id: "bm-joyous-saturday-joyous-saturday-matins-psali-and-madih", title: "Joyous Saturday - Matins Psali and Madih", copticTitle: "", tune: "Joyous Saturday", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Joyous Saturday/Joyous Saturday - Matins Psali and Madih.mp3"),
                StarterHymn(id: "bm-joyous-saturday-joyous-saturday-matins-psalm", title: "Joyous Saturday - Matins Psalm", copticTitle: "", tune: "Joyous Saturday", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Joyous Saturday/Joyous Saturday - Matins Psalm.mp3"),
                StarterHymn(id: "bm-joyous-saturday-joyous-saturday-morning-bell-verses-mati", title: "Joyous Saturday - Morning Bell Verses (Matins)", copticTitle: "", tune: "Joyous Saturday", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Joyous Saturday/Joyous Saturday - Morning Bell Verses (Matins).mp3"),
                StarterHymn(id: "bm-joyous-saturday-joyous-saturday-ten-o-osht-hymn-of-bless", title: "Joyous Saturday - Ten O'osht (Hymn of Blessing) and Erep-esmo", copticTitle: "", tune: "Joyous Saturday", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Joyous Saturday/Joyous Saturday - Ten O'osht (Hymn of Blessing) and Erep-esmo.mp3"),
                StarterHymn(id: "bm-joyous-saturday-joyous-saturday-tenen", title: "Joyous Saturday - Tenen", copticTitle: "", tune: "Joyous Saturday", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Joyous Saturday/Joyous Saturday - Tenen.mp3"),
                StarterHymn(id: "bm-joyous-saturday-joyous-saturday-third-canticle-hoos-3", title: "Joyous Saturday - Third Canticle (Hoos 3)", copticTitle: "", tune: "Joyous Saturday", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Joyous Saturday/Joyous Saturday - Third Canticle (Hoos 3).mp3")
            ]
            )
        ],
            starterHymns: []
        ),
        LiturgicalSection(
            id: "sacraments-rites",
            title: "Sacraments & Special Rites",
            icon: "hands.sparkles",
            children: [],
            starterHymns: [
            StarterHymn(id: "bm-sacraments-and-special-rites-holy-matrimony-complete-rite", title: "Holy Matrimony - Complete Rite", copticTitle: "", tune: "Liturgical Rite", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Sacraments and Special Rites/Holy Matrimony - Complete Rite.mp3"),
            StarterHymn(id: "bm-sacraments-and-special-rites-unction-of-the-sick-complete-rite", title: "Unction of the Sick - Complete Rite", copticTitle: "", tune: "Liturgical Rite", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Sacraments and Special Rites/Unction of the Sick - Complete Rite.mp3")
        ]
        ),
        LiturgicalSection(
            id: "annual-general",
            title: "Annual & General",
            icon: "music.note",
            children: [],
            starterHymns: [
            StarterHymn(id: "bm-annual-and-general-o-nem-nai", title: "O-nem-nai", copticTitle: "", tune: "Annual", lyrics: "", hazzatNotes: "Recorded by Deacon Boles Malak.", audioPath: "media/audio/boles-malak/Annual and General/O-nem-nai.mp3")
        ]
        )
    ]

    static func sectionTree(for moalemId: String) -> [LiturgicalSection] {
        moalemId == "boles-malak" ? bolesMalakTree : sectionTree
    }
}
