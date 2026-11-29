cask "effectcraft" do
    version "0.26.0"

    on_macos do
        url "https://github.com/storytold/effectcraft/releases/download/v0.26.0/effectcraft-0.26.0-macos-universal.dmg"
        sha256 "0e522f524168be056d575c216f8ff0c94ecf917f3b1f806e352c82af60209179"
        app "EffectCraft.app"
        zap trash: [
            "~/Library/Application Support/EffectCraft",
            "~/Library/Caches/EffectCraft",
        ]
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/effectcraft/releases/download/v0.26.0/effectcraft-0.26.0-linux-aarch64.AppImage"
            sha256 "a48eaf0d46ac5dff4f9d954dc1509a85d5b498c6c488ccc46de400c7c4096afe"
            app_image "effectcraft-0.26.0-linux-aarch64.AppImage", target: "EffectCraft.AppImage"
        else
            url "https://github.com/storytold/effectcraft/releases/download/v0.26.0/effectcraft-0.26.0-linux-x86_64.AppImage"
            sha256 "34bb3aa28e07ad910651337b56488d8f231e5e8fc643da6678279e6607b25e8b"
            app_image "effectcraft-0.26.0-linux-x86_64.AppImage", target: "EffectCraft.AppImage"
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
