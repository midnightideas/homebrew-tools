cask "deckcraft" do
    version "0.20.0"

    on_macos do
        url "https://github.com/storytold/deckcraft/releases/download/v0.20.0/deckcraft-0.20.0-macos-universal.dmg"
        sha256 "e820ee8f0d4cf938de1e759607a45e6361111c938eca1491c796d5825d6ead86"
        app "DeckCraft.app"
        zap trash: [
            "~/Library/Application Support/DeckCraft",
        ]
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/deckcraft/releases/download/v0.20.0/deckcraft-0.20.0-linux-aarch64.AppImage"
            sha256 "c56caa0b4f183a27f5efa0168a446faacb47867f5cb153ae709fdbdc2e771f46"
            app_image "deckcraft-0.20.0-linux-aarch64.AppImage", target: "DeckCraft.AppImage"
        else
            url "https://github.com/storytold/deckcraft/releases/download/v0.20.0/deckcraft-0.20.0-linux-x86_64.AppImage"
            sha256 "55343fb3b2dcb1ffca35623b0f8321cdee59639edfad2c66a30bfba960058ed0"
            app_image "deckcraft-0.20.0-linux-x86_64.AppImage", target: "DeckCraft.AppImage"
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
