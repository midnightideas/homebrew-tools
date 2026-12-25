cask "wordcraft" do
    version "0.22.0"

    on_macos do
        url "https://github.com/storytold/wordcraft/releases/download/v0.22.0/wordcraft-0.22.0-macos-universal.dmg"
        sha256 "b5814da59156c426652a74c939b60f925cda56da71b61d594e28c1e625a9f437"
        app "WordCraft.app"
        zap trash: [
            "~/Library/Application Support/WordCraft",
        ]
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/wordcraft/releases/download/v0.22.0/wordcraft-0.22.0-linux-aarch64.AppImage"
            sha256 "27e9f13bb8ff03725f22ea5412c4e0c85bcc8633eb2b832f4436d779646f4765"
            app_image "wordcraft-0.22.0-linux-aarch64.AppImage", target: "WordCraft.AppImage"
        else
            url "https://github.com/storytold/wordcraft/releases/download/v0.22.0/wordcraft-0.22.0-linux-x86_64.AppImage"
            sha256 "976e2aef6a73c3729927cb514b82968ff16f1710932f8f2ded6cc97d3277dd7b"
            app_image "wordcraft-0.22.0-linux-x86_64.AppImage", target: "WordCraft.AppImage"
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
