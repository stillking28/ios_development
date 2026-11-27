//
//  Track.swift
//  DalaPlayer
//

/// One track of the player. `fileName` is the audio file name in the bundle without the extension.
struct Track {
    let title: String
    let artist: String
    let fileName: String
    let coverImageName: String
}

/// The only place where the track list is defined.
enum TrackLibrary {

    /// Audio files live in the `Audio` folder of the app target.
    static let fileExtension = "mp3"

    static let tracks: [Track] = [
        Track(title: "Steppe Sunrise", artist: "Dala Ensemble", fileName: "track01", coverImageName: "cover01"),
        Track(title: "Altai Wind", artist: "Dala Ensemble", fileName: "track02", coverImageName: "cover02"),
        Track(title: "Charyn Canyon", artist: "Nomad Strings", fileName: "track03", coverImageName: "cover03"),
        Track(title: "Kolsay Lakes", artist: "Nomad Strings", fileName: "track04", coverImageName: "cover04"),
        Track(title: "Night in Turkestan", artist: "Silk Road Trio", fileName: "track05", coverImageName: "cover05"),
        Track(title: "Burabay Pines", artist: "Silk Road Trio", fileName: "track06", coverImageName: "cover06"),
        Track(title: "Golden Eagle", artist: "Synth Nomads", fileName: "track07", coverImageName: "cover07"),
        Track(title: "Baikonur Lift-off", artist: "Synth Nomads", fileName: "track08", coverImageName: "cover08"),
        Track(title: "Almaty Lights", artist: "Lo-fi Steppe", fileName: "track09", coverImageName: "cover09"),
        Track(title: "Caspian Shore", artist: "Lo-fi Steppe", fileName: "track10", coverImageName: "cover10"),
    ]
}
