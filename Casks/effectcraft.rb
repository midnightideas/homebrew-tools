cask "effectcraft" do
    version "0.27.0"

    on_macos do
        url "https://github.com/storytold/effectcraft/releases/download/v0.27.0/effectcraft-0.27.0-macos-universal.dmg"
        sha256 "1ff04409250ba20bdab792b2c903bf5bb1d34f97554950980e000dd1f54ed40c"
        app "EffectCraft.app"
        zap trash: [
            "~/Library/Application Support/EffectCraft",
            "~/Library/Caches/EffectCraft",
        ]
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/effectcraft/releases/download/v0.27.0/effectcraft-0.27.0-linux-aarch64.AppImage"
            sha256 "7006f8ba368ee18ff4b9831d8fed34c04c027096b87dc62151d19ce7f6ed36ec"
            app_image "effectcraft-0.27.0-linux-aarch64.AppImage", target: "EffectCraft.AppImage"
        else
            url "https://github.com/storytold/effectcraft/releases/download/v0.27.0/effectcraft-0.27.0-linux-x86_64.AppImage"
            sha256 "6a33f392fc74c7f7fe9c6c9436f6773c602bfcfd1f9d97411da2a594a61eb017"
            app_image "effectcraft-0.27.0-linux-x86_64.AppImage", target: "EffectCraft.AppImage"
        end
        zap trash: [
            "~/.config/effectcraft",
            "~/.cache/effectcraft",
            "~/.local/share/applications/ai.storyteller.effectcraft.desktop",
            "~/.local/share/icons/hicolor/256x256/apps/ai.storyteller.effectcraft.png",
        ]
    end

    name "EffectCraft"
    desc "After Effects-style motion graphics and compositing"
    homepage "https://github.com/storytold/effectcraft"

    livecheck do
        url :url
        strategy :github_latest
    end
end
