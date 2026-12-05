cask "wordcraft" do
    version "0.20.1"

    on_macos do
        url "https://github.com/storytold/wordcraft/releases/download/v0.20.1/wordcraft-0.20.1-macos-universal.dmg"
        sha256 "7729c6a2e8bcdd959193f4ad31e5489b98eec1835996518d132fa83436f86d0f"
        app "WordCraft.app"
        zap trash: [
            "~/Library/Application Support/WordCraft",
        ]
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/wordcraft/releases/download/v0.20.1/wordcraft-0.20.1-linux-aarch64.AppImage"
            sha256 "195ae1f038d7aa84efd3458d765e7ff9f24ff6c7c1239194a2ccf261ca59e2b2"
            app_image "wordcraft-0.20.1-linux-aarch64.AppImage", target: "WordCraft.AppImage"
        else
            url "https://github.com/storytold/wordcraft/releases/download/v0.20.1/wordcraft-0.20.1-linux-x86_64.AppImage"
            sha256 "4937537f356aac2b9948db95c91e33e6e64d50c4cbd9adf7f1afa088d77f4fc0"
            app_image "wordcraft-0.20.1-linux-x86_64.AppImage", target: "WordCraft.AppImage"
        end
        zap trash: [
            "~/.config/wordcraft",
            "~/.local/share/wordcraft",
        ]
    end

    name "WordCraft"
    desc "Word-style word processor for .docx files"
    homepage "https://github.com/storytold/wordcraft"

    livecheck do
        url :url
        strategy :github_latest
    end
end
