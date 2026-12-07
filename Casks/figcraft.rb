cask "figcraft" do
    version "0.20.0"

    on_macos do
        url "https://github.com/storytold/figcraft/releases/download/v0.20.0/figcraft-0.20.0-macos-universal.dmg"
        sha256 "862249c3c6b1a814bd901e6d57275029324b84aa10175e4ed9b040e75d73887e"
        app "FigCraft.app"
        zap trash: [
            "~/Library/Application Support/FigCraft",
        ]
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/figcraft/releases/download/v0.20.0/figcraft-0.20.0-linux-aarch64.AppImage"
            sha256 "518829d197902e59a4f76ac6da1b12e78a2fb28793c1c995214412b3ce8bc7d9"
            app_image "figcraft-0.20.0-linux-aarch64.AppImage", target: "FigCraft.AppImage"
        else
            url "https://github.com/storytold/figcraft/releases/download/v0.20.0/figcraft-0.20.0-linux-x86_64.AppImage"
            sha256 "eea8dcd11f767ec2ac9a302721cb88228fd3341d855c978e2b88ff197d444c08"
            app_image "figcraft-0.20.0-linux-x86_64.AppImage", target: "FigCraft.AppImage"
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
