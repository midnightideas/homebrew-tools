cask "figcraft" do
    version "0.19.0"

    on_macos do
        url "https://github.com/storytold/figcraft/releases/download/v0.19.0/figcraft-0.19.0-macos-universal.dmg"
        sha256 "42310e6653ed43124a167a566e43a0837897579f008276323eda62ab4a51448e"
        app "FigCraft.app"
        zap trash: [
            "~/Library/Application Support/FigCraft",
        ]
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/figcraft/releases/download/v0.19.0/figcraft-0.19.0-linux-aarch64.AppImage"
            sha256 "eac02874f85cc8b4325948a3aa2d954be994d8c8cb594a58536f09f57ff8e716"
            app_image "figcraft-0.19.0-linux-aarch64.AppImage", target: "FigCraft.AppImage"
        else
            url "https://github.com/storytold/figcraft/releases/download/v0.19.0/figcraft-0.19.0-linux-x86_64.AppImage"
            sha256 "3bf567cdb376cca02ad813fe7b0bb7564e2d14eb94ffa9f87fed588e791d5b51"
            app_image "figcraft-0.19.0-linux-x86_64.AppImage", target: "FigCraft.AppImage"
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
