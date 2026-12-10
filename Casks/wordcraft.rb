cask "wordcraft" do
    version "0.21.0"

    on_macos do
        url "https://github.com/storytold/wordcraft/releases/download/v0.21.0/wordcraft-0.21.0-macos-universal.dmg"
        sha256 "e08639baa1e45eed3341e4a91bab37e76b5cfbc259dd856bf2881a0264823cfa"
        app "WordCraft.app"
        zap trash: [
            "~/Library/Application Support/WordCraft",
        ]
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/wordcraft/releases/download/v0.21.0/wordcraft-0.21.0-linux-aarch64.AppImage"
            sha256 "d8df0903a28a71ac8260f712908998e56fa4bd04879fdb6e0ab09e63e6ddea80"
            app_image "wordcraft-0.21.0-linux-aarch64.AppImage", target: "WordCraft.AppImage"
        else
            url "https://github.com/storytold/wordcraft/releases/download/v0.21.0/wordcraft-0.21.0-linux-x86_64.AppImage"
            sha256 "caeeab2eb38eb289b556670c565f792bad98ffe587dba045f7a7c281e107f863"
            app_image "wordcraft-0.21.0-linux-x86_64.AppImage", target: "WordCraft.AppImage"
        end
        zap trash: [
            "~/.config/wordcraft",
            "~/.local/share/wordcraft",
        ]
    end

    name "WordCraft"
    desc "Word-style word processor for .docx files"
    homepage "https://github.com/storytold/wordcraft"

    livecheck do
        url :url
        strategy :github_latest
    end
end
