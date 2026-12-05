cask "vectorcraft" do
    version "0.25.2"

    on_macos do
        url "https://github.com/storytold/vectorcraft/releases/download/v0.25.2/vectorcraft-0.25.2-macos-universal.dmg"
        sha256 "b19f14d4a61b930f235dee7f519e73d0efd476a261183691e58afdff9e1f2221"
        app "VectorCraft.app"
        zap trash: [
            "~/Library/Application Support/VectorCraft",
        ]
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/vectorcraft/releases/download/v0.25.2/vectorcraft-0.25.2-linux-aarch64.AppImage"
            sha256 "92bdb02021787a9d75798feb818900d355e21a98afa08d36d32a9d5c519034c7"
            app_image "vectorcraft-0.25.2-linux-aarch64.AppImage", target: "VectorCraft.AppImage"
        else
            url "https://github.com/storytold/vectorcraft/releases/download/v0.25.2/vectorcraft-0.25.2-linux-x86_64.AppImage"
            sha256 "2a20e8d87f79cce96b26d1edef3e5eef44aafa5a687b5db42975dd4465dce539"
            app_image "vectorcraft-0.25.2-linux-x86_64.AppImage", target: "VectorCraft.AppImage"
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
