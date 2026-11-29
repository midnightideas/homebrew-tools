cask "filmcraft" do
    version "0.21.0"

    on_macos do
        url "https://github.com/storytold/filmcraft/releases/download/v0.21.0/filmcraft-0.21.0-macos-universal.dmg"
        sha256 "9dd295d4796fda61bdf1ee44486ee8ab937f78d972087902e06211009e7de48e"
        app "FilmCraft.app"
        zap trash: [
            "~/Library/Application Support/FilmCraft",
        ]
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/filmcraft/releases/download/v0.21.0/filmcraft-0.21.0-linux-aarch64.AppImage"
            sha256 "d359f8d38a2734b76ab1c20bf79e20cd1fae20ddc2ae8ae955330ecc770d319f"
            app_image "filmcraft-0.21.0-linux-aarch64.AppImage", target: "FilmCraft.AppImage"
        else
            url "https://github.com/storytold/filmcraft/releases/download/v0.21.0/filmcraft-0.21.0-linux-x86_64.AppImage"
            sha256 "3479b541325f0ceb6353a8322af85b6e4f14fe035f322190906f8d3cf8a3b9a5"
            app_image "filmcraft-0.21.0-linux-x86_64.AppImage", target: "FilmCraft.AppImage"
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
