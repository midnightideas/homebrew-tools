cask "vectorcraft" do
    version "0.25.0"

    on_macos do
        url "https://github.com/storytold/vectorcraft/releases/download/v0.25.0/vectorcraft-0.25.0-macos-universal.dmg"
        sha256 "2ac9b649ddfa7ace594de600dfcac38aec3acee69ee1fd1c80e80023b45ef602"
        app "VectorCraft.app"
        zap trash: [
            "~/Library/Application Support/VectorCraft",
        ]
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/vectorcraft/releases/download/v0.25.0/vectorcraft-0.25.0-linux-aarch64.AppImage"
            sha256 "e19e15b085ccd2cef41683d0d4120c463013bf9efe4e3edfdb54bbaa0262b6df"
            app_image "vectorcraft-0.25.0-linux-aarch64.AppImage", target: "VectorCraft.AppImage"
        else
            url "https://github.com/storytold/vectorcraft/releases/download/v0.25.0/vectorcraft-0.25.0-linux-x86_64.AppImage"
            sha256 "87e1fa9f292620ddf0e3a06ce7ef63a32a1a8435e9bb5eef5a9970b1a5d3e30d"
            app_image "vectorcraft-0.25.0-linux-x86_64.AppImage", target: "VectorCraft.AppImage"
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
