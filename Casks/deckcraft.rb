cask "deckcraft" do
    version "0.21.0"

    on_macos do
        url "https://github.com/storytold/deckcraft/releases/download/v0.21.0/deckcraft-0.21.0-macos-universal.dmg"
        sha256 "7f1dc6aa65dc8f5bce734c2b322a978c11e951830fd3d0ccf06d6b993ba31609"
        app "DeckCraft.app"
        zap trash: [
            "~/Library/Application Support/DeckCraft",
        ]
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/deckcraft/releases/download/v0.21.0/deckcraft-0.21.0-linux-aarch64.AppImage"
            sha256 "4e0adc19ac79ee6bdedaff5e1d1eed8a264292bdcb201b56e44d03bc5dd37b5b"
            app_image "deckcraft-0.21.0-linux-aarch64.AppImage", target: "DeckCraft.AppImage"
        else
            url "https://github.com/storytold/deckcraft/releases/download/v0.21.0/deckcraft-0.21.0-linux-x86_64.AppImage"
            sha256 "eb68ab12287e12c6d2ff9b2a8cd928a944f62e318762f8cc74d79037a24cddd3"
            app_image "deckcraft-0.21.0-linux-x86_64.AppImage", target: "DeckCraft.AppImage"
        end
        zap trash: [
            "~/.config/deckcraft",
            "~/.local/share/deckcraft",
        ]
    end

    name "DeckCraft"
    desc "PowerPoint-style presentation builder"
    homepage "https://github.com/storytold/deckcraft"

    livecheck do
        url :url
        strategy :github_latest
    end
end
