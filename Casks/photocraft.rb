cask "photocraft" do
    version "0.24.6"

    on_macos do
        url "https://github.com/storytold/photocraft/releases/download/v0.24.6/photocraft-0.24.6-macos-universal.dmg"
        sha256 "27374a348493300059273cac4b8f62ddc2d732b946b90bec42820eb6f80f2117"
        app "PhotoCraft.app"
        zap trash: [
            "~/Library/Application Support/Photocraft",
        ]
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/photocraft/releases/download/v0.24.6/photocraft-0.24.6-linux-aarch64.AppImage"
            sha256 "8a06033d0af3b3415565b05b4faa531b386301dc3454eb9b68e73825f921f840"
            app_image "photocraft-0.24.6-linux-aarch64.AppImage", target: "PhotoCraft.AppImage"
        else
            url "https://github.com/storytold/photocraft/releases/download/v0.24.6/photocraft-0.24.6-linux-x86_64.AppImage"
            sha256 "997155e6c0eeec84b90011f5d2e409414d730b9e62dc17b203ffb18edcb899fa"
            app_image "photocraft-0.24.6-linux-x86_64.AppImage", target: "PhotoCraft.AppImage"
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
