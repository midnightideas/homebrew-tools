cask "photocraft" do
    version "0.24.1"

    on_macos do
        url "https://github.com/storytold/photocraft/releases/download/v0.24.1/photocraft-0.24.1-macos-universal.dmg"
        sha256 "42f821625362b33d9c8877e8af6602efc8af1ba912963dbe8dc0b168c262310d"
        app "PhotoCraft.app"
        zap trash: [
            "~/Library/Application Support/Photocraft",
        ]
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/photocraft/releases/download/v0.24.1/photocraft-0.24.1-linux-aarch64.AppImage"
            sha256 "96100e20a956254bf777a69cfa0296d84dfd6ad832a7a65d866dac79338e41f6"
            app_image "photocraft-0.24.1-linux-aarch64.AppImage", target: "PhotoCraft.AppImage"
        else
            url "https://github.com/storytold/photocraft/releases/download/v0.24.1/photocraft-0.24.1-linux-x86_64.AppImage"
            sha256 "f31f5cbb8f806f1e29e7989b0065338891e9b5ebb6cdfbf15001f92035c6ce15"
            app_image "photocraft-0.24.1-linux-x86_64.AppImage", target: "PhotoCraft.AppImage"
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
