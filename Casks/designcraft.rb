cask "designcraft" do
    version "0.22.0"

    on_macos do
        url "https://github.com/storytold/designcraft/releases/download/v0.22.0/designcraft-0.22.0-macos-universal.dmg"
        sha256 "46ad9c9826ec5915d4682d22b5add6dab96e34b4b1ae77bdaec2284412dd3443"
        app "DesignCraft.app"
        zap trash: [
            "~/Library/Application Support/DesignCraft",
        ]
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/designcraft/releases/download/v0.22.0/designcraft-0.22.0-linux-aarch64.AppImage"
            sha256 "edce6504ae81846c10c4a28533cde6539ff3484cf69fe767d011dad7835efbd9"
            app_image "designcraft-0.22.0-linux-aarch64.AppImage", target: "DesignCraft.AppImage"
        else
            url "https://github.com/storytold/designcraft/releases/download/v0.22.0/designcraft-0.22.0-linux-x86_64.AppImage"
            sha256 "f848d467e462c408dcab166d70f4c1b4a847cc0d2975e593441f03d752a7efa4"
            app_image "designcraft-0.22.0-linux-x86_64.AppImage", target: "DesignCraft.AppImage"
        end
        zap trash: [
            "~/.config/designcraft",
            "~/.local/share/designcraft",
        ]
    end

    name "DesignCraft"
    desc "InDesign-style page layout application"
    homepage "https://github.com/storytold/designcraft"

    livecheck do
        url :url
        strategy :github_latest
    end
end
