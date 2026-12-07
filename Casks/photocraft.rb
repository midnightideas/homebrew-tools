cask "photocraft" do
    version "0.24.2"

    on_macos do
        url "https://github.com/storytold/photocraft/releases/download/v0.24.2/photocraft-0.24.2-macos-universal.dmg"
        sha256 "d2356506df1532cc2f50e6f672c97cccc5cd84a23d8c80da5cb6e08502a77186"
        app "PhotoCraft.app"
        zap trash: [
            "~/Library/Application Support/Photocraft",
        ]
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/photocraft/releases/download/v0.24.2/photocraft-0.24.2-linux-aarch64.AppImage"
            sha256 "5580c2fda2f0525a99b037ed3de42e59684164ff2dec7bdd73a5d559a706bd19"
            app_image "photocraft-0.24.2-linux-aarch64.AppImage", target: "PhotoCraft.AppImage"
        else
            url "https://github.com/storytold/photocraft/releases/download/v0.24.2/photocraft-0.24.2-linux-x86_64.AppImage"
            sha256 "1fc58dafa598d0ae0a94ee36f17dace501c386d805e4e684fc006cf18a35d25a"
            app_image "photocraft-0.24.2-linux-x86_64.AppImage", target: "PhotoCraft.AppImage"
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
