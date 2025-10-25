//
//  ContentView.swift
//  EasyPlay
//
//  Created by Jonathon Tordilla on 10/24/25.
//

import SwiftUI
import AVKit // library with audiovisual tools

struct ContentView: View {
    @State private var audioPlayer: AVAudioPlayer! // create an audioplayer variable
    @State private var isPlaying = false // track if playing for button icon, need an updating state variable
    
    @State private var sound : String?
    @State private var currentSong : String?
    private var allSongs: [String] = [
        "chances-are",
        "the-twelfth-of-never",
        "when-sunny-gets-blue",
        "when-i-am-with-you",
        "wonderful-wonderful",
        "its-not-for-me-to-say",
        "come-to-me",
        "wild-is-the-wind",
        "no-love",
        "i-look-at-you",
        "put-your-head-on-my-shoulder",
        "diana",
        "you-are-my-destiny",
        "crazy-love",
        "dont-ever-leave-me",
        "summers-gone",
        "cant-help-falling-in-love",
        "suspicious-minds",
        "always-on-my-mind",
        "now-or-never",
        "love-me-tender",
        "are-you-lonesome-tonight",
        "how-great-thou-art",
        "come-fly-with-me",
        "the-best-is-yet-to-come",
        "the-way-you-look-tonight",
        "luck-be-a-lady",
        "fly-me-to-the-moon",
        "strangers-in-the-night",
        "new-york-new-york",
        "its-not-unusual",
        "green-green-grass-of-home",
        "cant-stop-loving-you",
        "whats-new-pussycat",
        "with-these-hands",
        "love",
        "i-dont-want-to-see-tomorrow",
        "unforgettable",
        "when-i-fall-in-love",
        "smile",
        "at-last",
        "crazy",
        "angel baby",
        "why-dont-you-believe-me",
        "there-goes-my-heart",
        "little-things-mean-a-lot",
        "unchained-melody"
    ]

    
    func loadSong(songName: String?) {
        /** Loads a song from files and re-initializes the audioPlayer */
        sound = Bundle.main.path(forResource: songName, ofType: "mp3")
        audioPlayer = try! AVAudioPlayer(contentsOf: URL(fileURLWithPath: sound!))
    }
    
    func playNextSong() {
        /** Plays a new, random song */
        audioPlayer.stop()
        
        let newSong = getRandomSong()
        loadSong(songName: newSong)
        currentSong = newSong // update the current song
        audioPlayer.play()
        isPlaying = true
    }
    
    func getRandomSong() -> String {
        /** Picks a random song string from the allSongs array */
        return allSongs.randomElement()!
    }
    
    func playPauseMusic() {
        /** Custom button action function that plays or pauses the song */
        if (!isPlaying) {
            audioPlayer.play()
            isPlaying = true
        } else {
            audioPlayer.pause()
            isPlaying = false
        }
    }
    
    func formatSongString(songId: String) -> String {
        let songArray = songId.split(separator: "-")
        let joinedSongArray = songArray.joined(separator: " ")
        return joinedSongArray.capitalized
    }
    
    var body: some View {
        ZStack {
            VStack {
                Text(formatSongString(songId: currentSong ?? "song")).font(.system(size: 50)).font(.largeTitle)
                HStack {
                    Spacer()
                    Button(action: {
                        playPauseMusic()
                    }) {
                        // use ternary to check if isPlaying is true or false
                        Image(systemName: isPlaying ? "pause.circle.fill" : "play.circle.fill").resizable()
                            .frame(width: 200, height: 200)
                            .aspectRatio(contentMode: .fit)
                    }
                    Spacer()
                    Button(action: {
                        // when the next button is clicked, pick another random song and play it
                        playNextSong()
                    }) {
                        Image(systemName: "chevron.right").resizable()
                            .frame(width: 150, height: 200)
                            .aspectRatio(contentMode: .fit)
                    }
                    Spacer()
                }
            }
        }
        .onAppear {
            // initially, pick a random song to play
            let firstSong = getRandomSong()
            currentSong = firstSong
            loadSong(songName: firstSong)
            audioPlayer = try! AVAudioPlayer(contentsOf: URL(fileURLWithPath: sound!))
        }
    }
}

#Preview {
    ContentView()
}
