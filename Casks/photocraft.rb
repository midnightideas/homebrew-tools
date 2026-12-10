cask "photocraft" do
    version "0.24.4"

    on_macos do
        url "https://github.com/storytold/photocraft/releases/download/v0.24.4/photocraft-0.24.4-macos-universal.dmg"
        sha256 "32b91f22983d69f8e74eaa7c5545bb5ebd5568cbb9ac24fb114b7876b54c93e6"
        app "PhotoCraft.app"
        zap trash: [
            "~/Library/Application Support/Photocraft",
        ]
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/photocraft/releases/download/v0.24.4/photocraft-0.24.4-linux-aarch64.AppImage"
            sha256 "fa85534ac2f51153b3c8e567369bf643202af5cb81e61be9bee8929892970e58"
            app_image "photocraft-0.24.4-linux-aarch64.AppImage", target: "PhotoCraft.AppImage"
        else
            url "https://github.com/storytold/photocraft/releases/download/v0.24.4/photocraft-0.24.4-linux-x86_64.AppImage"
            sha256 "f0ee15cde4ca3b9882477d26b6e7445905ee830ebf71e2d6a98f526a674a2c27"
            app_image "photocraft-0.24.4-linux-x86_64.AppImage", target: "PhotoCraft.AppImage"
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
