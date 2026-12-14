cask "lightcraft" do
    version "0.23.0"

    on_macos do
        url "https://github.com/storytold/lightcraft/releases/download/v0.23.0/lightcraft-0.23.0-macos-universal.dmg"
        sha256 "02b3d91b4cdc409cf423a0443906f275ee26993ee2705254f303dd2a001b5dc1"
        app "LightCraft.app"
        zap trash: [
            "~/Library/Application Support/LightCraft",
        ]
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/lightcraft/releases/download/v0.23.0/lightcraft-0.23.0-linux-aarch64.AppImage"
            sha256 "feb453d6b30111f259e9192d5a1789e77b41b0e33aba4ffc04f73533b8c4e84d"
            app_image "lightcraft-0.23.0-linux-aarch64.AppImage", target: "LightCraft.AppImage"
        else
            url "https://github.com/storytold/lightcraft/releases/download/v0.23.0/lightcraft-0.23.0-linux-x86_64.AppImage"
            sha256 "3ff667803365f92868a20ca3ae9f71fbb3de51c36f677cf62eea96bfde123606"
            app_image "lightcraft-0.23.0-linux-x86_64.AppImage", target: "LightCraft.AppImage"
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
