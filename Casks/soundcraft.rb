cask "soundcraft" do
    version "0.21.0"

    on_macos do
        url "https://github.com/storytold/soundcraft/releases/download/v0.21.0/soundcraft-0.21.0-macos-universal.dmg"
        sha256 "68699f641ca74ff05217257b116444a672d4a9d44759788eb71d68554bbce752"
        app "SoundCraft.app"
        zap trash: [
            "~/Library/Application Support/SoundCraft",
        ]
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/soundcraft/releases/download/v0.21.0/soundcraft-0.21.0-linux-aarch64.AppImage"
            sha256 "c5e4c85578287d2045c875e07064917cf22bfd87c341d52400317e1eba598aa9"
            app_image "soundcraft-0.21.0-linux-aarch64.AppImage", target: "SoundCraft.AppImage"
        else
            url "https://github.com/storytold/soundcraft/releases/download/v0.21.0/soundcraft-0.21.0-linux-x86_64.AppImage"
            sha256 "26844a28fb90a0491b9d170a9d42c102f75be2d23341309b667a1fd45cef6210"
            app_image "soundcraft-0.21.0-linux-x86_64.AppImage", target: "SoundCraft.AppImage"
        end
        zap trash: [
            "~/.config/soundcraft",
        ]
    end

    name "SoundCraft"
    desc "Pro Tools-style digital audio workstation"
    homepage "https://github.com/storytold/soundcraft"

    livecheck do
        url :url
        strategy :github_latest
    end
end
