cask "wordcraft" do
    version "0.20.2"

    on_macos do
        url "https://github.com/storytold/wordcraft/releases/download/v0.20.2/wordcraft-0.20.2-macos-universal.dmg"
        sha256 "51e4acf47bb1bf7e52dddb92daab16624b34a36ffbd474a85c43243f9a907362"
        app "WordCraft.app"
        zap trash: [
            "~/Library/Application Support/WordCraft",
        ]
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/wordcraft/releases/download/v0.20.2/wordcraft-0.20.2-linux-aarch64.AppImage"
            sha256 "cbc851fd51869ee57a9d3f577bc36ea18dd1e567ce8b6fcba8a5ed815a117bb5"
            app_image "wordcraft-0.20.2-linux-aarch64.AppImage", target: "WordCraft.AppImage"
        else
            url "https://github.com/storytold/wordcraft/releases/download/v0.20.2/wordcraft-0.20.2-linux-x86_64.AppImage"
            sha256 "d93a0786df18ccf1721329fb8f7ce6e8e5b55b69183030e2f807587cbea7f490"
            app_image "wordcraft-0.20.2-linux-x86_64.AppImage", target: "WordCraft.AppImage"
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
