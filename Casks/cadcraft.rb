cask "cadcraft" do
    version "0.22.1"

    on_macos do
        url "https://github.com/storytold/cadcraft/releases/download/v0.22.1/cadcraft-0.22.1-macos-universal.dmg"
        sha256 "eeea2d3e6ca219570e6656661748d8bea122ac07d62076bd07cc61c76c0ca2bf"
        app "CADCraft.app"
        zap trash: [
            "~/Library/Application Support/CADCraft",
        ]
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/cadcraft/releases/download/v0.22.1/cadcraft-0.22.1-linux-aarch64.AppImage"
            sha256 "310128cc6eb73720737c11b66a87ea66ddfa3d60369fd1e58f82a66c4be04b07"
            app_image "cadcraft-0.22.1-linux-aarch64.AppImage", target: "CADCraft.AppImage"
        else
            url "https://github.com/storytold/cadcraft/releases/download/v0.22.1/cadcraft-0.22.1-linux-x86_64.AppImage"
            sha256 "29bb67253e8ca5e07b608455a26ea62a92d6a3ef1dfa00711d3669ee6b4ac8fb"
            app_image "cadcraft-0.22.1-linux-x86_64.AppImage", target: "CADCraft.AppImage"
        end
        zap trash: [
            "~/.config/cadcraft",
            "~/.cache/cadcraft-control-*.token",
        ]
    end

    name "CADCraft"
    desc "AutoCAD-style 2D/3D CAD application"
    homepage "https://github.com/storytold/cadcraft"

    livecheck do
        url :url
        strategy :github_latest
    end
end
