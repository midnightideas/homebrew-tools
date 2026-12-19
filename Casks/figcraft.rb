cask "figcraft" do
    version "0.21.0"

    on_macos do
        url "https://github.com/storytold/figcraft/releases/download/v0.21.0/figcraft-0.21.0-macos-universal.dmg"
        sha256 "54dc8c49ae2e1231790d39db819ff59cfec293ee71fae25098b61b2ff1ee4fd4"
        app "FigCraft.app"
        zap trash: [
            "~/Library/Application Support/FigCraft",
        ]
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/figcraft/releases/download/v0.21.0/figcraft-0.21.0-linux-aarch64.AppImage"
            sha256 "e8bac0bab653cc81373a27d200c069a3577abee1a5b68d05b86f3e9f5dfe5d84"
            app_image "figcraft-0.21.0-linux-aarch64.AppImage", target: "FigCraft.AppImage"
        else
            url "https://github.com/storytold/figcraft/releases/download/v0.21.0/figcraft-0.21.0-linux-x86_64.AppImage"
            sha256 "cbba42e6f9173c68e76dbbfbc1ea08e0be9736191b876353ae39e96e0e441e27"
            app_image "figcraft-0.21.0-linux-x86_64.AppImage", target: "FigCraft.AppImage"
        end
        zap trash: [
            "~/.config/FigCraft",
            "~/.local/share/applications/ai.storyteller.figcraft.desktop",
            "~/.local/share/icons/hicolor/*/apps/ai.storyteller.figcraft.*",
        ]
    end

    name "FigCraft"
    desc "Figma-style collaborative design and prototyping tool"
    homepage "https://github.com/storytold/figcraft"

    livecheck do
        url :url
        strategy :github_latest
    end
end
