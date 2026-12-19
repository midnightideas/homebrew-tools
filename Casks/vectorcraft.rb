cask "vectorcraft" do
    version "0.26.0"

    on_macos do
        url "https://github.com/storytold/vectorcraft/releases/download/v0.26.0/vectorcraft-0.26.0-macos-universal.dmg"
        sha256 "45f16c11365922be0c412cbf7203aec4b8730dd5a0d0d83664ed3ad3bd7e44fb"
        app "VectorCraft.app"
        zap trash: [
            "~/Library/Application Support/VectorCraft",
        ]
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/vectorcraft/releases/download/v0.26.0/vectorcraft-0.26.0-linux-aarch64.AppImage"
            sha256 "9829352f1dec617d99e179c55bb21d657f7b0cebead2c5f8c5aaeb0d4c0e711e"
            app_image "vectorcraft-0.26.0-linux-aarch64.AppImage", target: "VectorCraft.AppImage"
        else
            url "https://github.com/storytold/vectorcraft/releases/download/v0.26.0/vectorcraft-0.26.0-linux-x86_64.AppImage"
            sha256 "91aafaa78d57a5bf69d249981e6bb2ab3c0e4796fe278945694ab2cdf649c558"
            app_image "vectorcraft-0.26.0-linux-x86_64.AppImage", target: "VectorCraft.AppImage"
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
