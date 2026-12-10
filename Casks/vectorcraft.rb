cask "vectorcraft" do
    version "0.25.3"

    on_macos do
        url "https://github.com/storytold/vectorcraft/releases/download/v0.25.3/vectorcraft-0.25.3-macos-universal.dmg"
        sha256 "140024ce2f21ad467207f4d87aa7e815024cfc1e49c3e4ab26d19a942135c6f1"
        app "VectorCraft.app"
        zap trash: [
            "~/Library/Application Support/VectorCraft",
        ]
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/vectorcraft/releases/download/v0.25.3/vectorcraft-0.25.3-linux-aarch64.AppImage"
            sha256 "2a4804d1ecc8787fb7db39aa232037b07c193e5db0b43a5219bb7b0599602a45"
            app_image "vectorcraft-0.25.3-linux-aarch64.AppImage", target: "VectorCraft.AppImage"
        else
            url "https://github.com/storytold/vectorcraft/releases/download/v0.25.3/vectorcraft-0.25.3-linux-x86_64.AppImage"
            sha256 "de07b088d5645b5c79b7473f15841377c81ade4ae0186dc6c364a47cd9271744"
            app_image "vectorcraft-0.25.3-linux-x86_64.AppImage", target: "VectorCraft.AppImage"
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
