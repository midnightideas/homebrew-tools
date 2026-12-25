cask "lightcraft" do
    version "0.24.0"

    on_macos do
        url "https://github.com/storytold/lightcraft/releases/download/v0.24.0/lightcraft-0.24.0-macos-universal.dmg"
        sha256 "f8380c7fade46c69812e5a6e338481cbd492ead479fcacf48087a82023625602"
        app "LightCraft.app"
        zap trash: [
            "~/Library/Application Support/LightCraft",
        ]
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/lightcraft/releases/download/v0.24.0/lightcraft-0.24.0-linux-aarch64.AppImage"
            sha256 "54cb43fe473c3bd7a97a172769abac87fe76c9953bddabe3a284689e1339de08"
            app_image "lightcraft-0.24.0-linux-aarch64.AppImage", target: "LightCraft.AppImage"
        else
            url "https://github.com/storytold/lightcraft/releases/download/v0.24.0/lightcraft-0.24.0-linux-x86_64.AppImage"
            sha256 "b6be2fcf5debfd1b242b2b947c385c8eaea4e1b643c44dce1c3e60604e31ec89"
            app_image "lightcraft-0.24.0-linux-x86_64.AppImage", target: "LightCraft.AppImage"
        end
        zap trash: [
            "~/.config/lightcraft",
        ]
    end

    name "LightCraft"
    desc "Lightroom-style photo library and raw development"
    homepage "https://github.com/storytold/lightcraft"

    livecheck do
        url :url
        strategy :github_latest
    end
end
