cask "cadcraft" do
    version "0.21.0"

    on_macos do
        url "https://github.com/storytold/cadcraft/releases/download/v0.21.0/cadcraft-0.21.0-macos-universal.dmg"
        sha256 "e5b64321393ae4d2dd3a24c320e57b7d8d4977c0b1b7ec627ee11a4308019c1c"
        app "CADCraft.app"
        zap trash: [
            "~/Library/Application Support/CADCraft",
        ]
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/cadcraft/releases/download/v0.21.0/cadcraft-0.21.0-linux-aarch64.AppImage"
            sha256 "12c8971398bc005475dd618bd87cba99dad4f78cb90c694325d52efa3b7613df"
            app_image "cadcraft-0.21.0-linux-aarch64.AppImage", target: "CADCraft.AppImage"
        else
            url "https://github.com/storytold/cadcraft/releases/download/v0.21.0/cadcraft-0.21.0-linux-x86_64.AppImage"
            sha256 "ff4123478f18e5a7e9d0678c1dd9131ede72868f2bfd4201e09b89be9c5c75ee"
            app_image "cadcraft-0.21.0-linux-x86_64.AppImage", target: "CADCraft.AppImage"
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
