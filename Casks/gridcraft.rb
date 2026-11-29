cask "gridcraft" do
    version "0.20.0"

    on_macos do
        url "https://github.com/storytold/gridcraft/releases/download/v0.20.0/gridcraft-0.20.0-macos-universal.dmg"
        sha256 "219bb77ca8dcd1a32d05db241c3ffef5dcfa263740c53dbdd44a235e4c59a098"
        app "GridCraft.app"
        zap trash: [
            "~/Library/Application Support/GridCraft",
        ]
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/gridcraft/releases/download/v0.20.0/gridcraft-0.20.0-linux-aarch64.AppImage"
            sha256 "28444fb0f0ab3bc6e511abf53e15d38f442c53f1f77c740ea2d7c012deec34af"
            app_image "gridcraft-0.20.0-linux-aarch64.AppImage", target: "GridCraft.AppImage"
        else
            url "https://github.com/storytold/gridcraft/releases/download/v0.20.0/gridcraft-0.20.0-linux-x86_64.AppImage"
            sha256 "1dbbf8f11a7a3af6dff2b7d094107a26e2ff2a5014d5fb9a9553707c0f1d2235"
            app_image "gridcraft-0.20.0-linux-x86_64.AppImage", target: "GridCraft.AppImage"
        end
        zap trash: [
            "~/.config/gridcraft",
            "~/.cache/gridcraft",
        ]
    end

    name "GridCraft"
    desc "Excel-style spreadsheet application"
    homepage "https://github.com/storytold/gridcraft"

    livecheck do
        url :url
        strategy :github_latest
    end
end
