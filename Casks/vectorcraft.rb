cask "vectorcraft" do
    version "0.27.0"

    on_macos do
        url "https://github.com/storytold/vectorcraft/releases/download/v0.27.0/vectorcraft-0.27.0-macos-universal.dmg"
        sha256 "7a6e45b3fe405626eedc7410525520034ab9d38d00c7cbfc7d8f9a8445737f52"
        app "VectorCraft.app"
        zap trash: [
            "~/Library/Application Support/VectorCraft",
        ]
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/vectorcraft/releases/download/v0.27.0/vectorcraft-0.27.0-linux-aarch64.AppImage"
            sha256 "2c0b291e2a383297cfddca3b6db10f19ba1466b3106a49f825319fd6232eeec9"
            app_image "vectorcraft-0.27.0-linux-aarch64.AppImage", target: "VectorCraft.AppImage"
        else
            url "https://github.com/storytold/vectorcraft/releases/download/v0.27.0/vectorcraft-0.27.0-linux-x86_64.AppImage"
            sha256 "1f99cde635864649b166400591ef5a98af1617a879666b5a85f359b090fc5f25"
            app_image "vectorcraft-0.27.0-linux-x86_64.AppImage", target: "VectorCraft.AppImage"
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
