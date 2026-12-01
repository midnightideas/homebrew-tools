cask "vectorcraft" do
    version "0.25.1"

    on_macos do
        url "https://github.com/storytold/vectorcraft/releases/download/v0.25.1/vectorcraft-0.25.1-macos-universal.dmg"
        sha256 "1f6e1e0a9fb894c7653aceb1e9d84ac9cd31b46fcf4d1c6f7f4e10b203c7d13b"
        app "VectorCraft.app"
        zap trash: [
            "~/Library/Application Support/VectorCraft",
        ]
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/vectorcraft/releases/download/v0.25.1/vectorcraft-0.25.1-linux-aarch64.AppImage"
            sha256 "646b6e3f15d865ea79c3b2406f88338e1a540cc08ae065e247c9177b4432baec"
            app_image "vectorcraft-0.25.1-linux-aarch64.AppImage", target: "VectorCraft.AppImage"
        else
            url "https://github.com/storytold/vectorcraft/releases/download/v0.25.1/vectorcraft-0.25.1-linux-x86_64.AppImage"
            sha256 "a2cb8594bd7f5bbaeb74b39b4a365561027cacdb86b1275ccc7121cebcf7fef4"
            app_image "vectorcraft-0.25.1-linux-x86_64.AppImage", target: "VectorCraft.AppImage"
        end
        zap trash: [
            "~/.config/vectorcraft",
        ]
    end

    name "VectorCraft"
    desc "Illustrator-style vector editor"
    homepage "https://github.com/storytold/vectorcraft"

    livecheck do
        url :url
        strategy :github_latest
    end
end
