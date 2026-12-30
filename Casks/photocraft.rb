cask "photocraft" do
    version "0.25.0"

    on_macos do
        url "https://github.com/storytold/photocraft/releases/download/v0.25.0/photocraft-0.25.0-macos-universal.dmg"
        sha256 "d12736c12a3a2b8b6631437cef6f0317d7451f70b9eac14d2d82d95f8fe93c37"
        app "PhotoCraft.app"
        zap trash: [
            "~/Library/Application Support/Photocraft",
        ]
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/photocraft/releases/download/v0.25.0/photocraft-0.25.0-linux-aarch64.AppImage"
            sha256 "084f72297f5b5dea5f55642f0640642eeca042f76a7e3341c200db9b86b5e6dc"
            app_image "photocraft-0.25.0-linux-aarch64.AppImage", target: "PhotoCraft.AppImage"
        else
            url "https://github.com/storytold/photocraft/releases/download/v0.25.0/photocraft-0.25.0-linux-x86_64.AppImage"
            sha256 "0df75b78da252b2f184d140d2aef1b9c392330105d2296c39889fabb0663d3db"
            app_image "photocraft-0.25.0-linux-x86_64.AppImage", target: "PhotoCraft.AppImage"
        end
        zap trash: [
            "~/.config/photocraft",
            "~/.local/state/photocraft",
            "~/.local/share/applications/ai.storyteller.photocraft.desktop",
            "~/.local/share/icons/hicolor/*/apps/ai.storyteller.photocraft.*",
        ]
    end

    name "PhotoCraft"
    desc "Photoshop-style raster image editor"
    homepage "https://github.com/storytold/photocraft"

    livecheck do
        url :url
        strategy :github_latest
    end
end
