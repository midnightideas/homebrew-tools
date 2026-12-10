cask "filmcraft" do
    version "0.21.1"

    on_macos do
        url "https://github.com/storytold/filmcraft/releases/download/v0.21.1/filmcraft-0.21.1-macos-universal.dmg"
        sha256 "9863884af2e4cb3ef357d5ddd373f62c624d62f8fec9f31d09a136b243d533c3"
        app "FilmCraft.app"
        zap trash: [
            "~/Library/Application Support/FilmCraft",
        ]
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/filmcraft/releases/download/v0.21.1/filmcraft-0.21.1-linux-aarch64.AppImage"
            sha256 "3d96acd64d25f8d61690eb72398c55a79d947ef41a67c35d121d1bec9eea71f0"
            app_image "filmcraft-0.21.1-linux-aarch64.AppImage", target: "FilmCraft.AppImage"
        else
            url "https://github.com/storytold/filmcraft/releases/download/v0.21.1/filmcraft-0.21.1-linux-x86_64.AppImage"
            sha256 "02e4ac0b63d67caaa941bdebac69408639dcd248995f1a19d525b6bbc90c91c8"
            app_image "filmcraft-0.21.1-linux-x86_64.AppImage", target: "FilmCraft.AppImage"
        end
        zap trash: [
            "~/.local/share/filmcraft",
        ]
    end

    name "FilmCraft"
    desc "Premiere-style non-linear video editor"
    homepage "https://github.com/storytold/filmcraft"

    livecheck do
        url :url
        strategy :github_latest
    end
end
