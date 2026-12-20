cask "designcraft" do
    version "0.23.0"

    on_macos do
        url "https://github.com/storytold/designcraft/releases/download/v0.23.0/designcraft-0.23.0-macos-universal.dmg"
        sha256 "6a9480ac3f2366fb10fc6c6adfa3df12ffe99981cd3c44d817b0a47e52bd2a75"
        app "DesignCraft.app"
        zap trash: [
            "~/Library/Application Support/DesignCraft",
        ]
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/designcraft/releases/download/v0.23.0/designcraft-0.23.0-linux-aarch64.AppImage"
            sha256 "babe958b40677412472bba0bb2171d231bbc7d5ff4681c5d31032e666deadc48"
            app_image "designcraft-0.23.0-linux-aarch64.AppImage", target: "DesignCraft.AppImage"
        else
            url "https://github.com/storytold/designcraft/releases/download/v0.23.0/designcraft-0.23.0-linux-x86_64.AppImage"
            sha256 "b654d12d032decf5a33d5ed9a06dd8843bf966318c1c712d74fc5b55cbd80d26"
            app_image "designcraft-0.23.0-linux-x86_64.AppImage", target: "DesignCraft.AppImage"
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
