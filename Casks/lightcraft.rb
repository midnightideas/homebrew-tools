cask "lightcraft" do
    version "0.22.0"

    on_macos do
        url "https://github.com/storytold/lightcraft/releases/download/v0.22.0/lightcraft-0.22.0-macos-universal.dmg"
        sha256 "296583a9771d5c14525d32a43f70275699303a6910774f49f14e4dcaf31a8c24"
        app "LightCraft.app"
        zap trash: [
            "~/Library/Application Support/LightCraft",
        ]
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/lightcraft/releases/download/v0.22.0/lightcraft-0.22.0-linux-aarch64.AppImage"
            sha256 "c2b0249c4923b0b0c9ad7d5d102cff13c9e6690c749b62d96709a28de145744f"
            app_image "lightcraft-0.22.0-linux-aarch64.AppImage", target: "LightCraft.AppImage"
        else
            url "https://github.com/storytold/lightcraft/releases/download/v0.22.0/lightcraft-0.22.0-linux-x86_64.AppImage"
            sha256 "ffcc2c93c821a49aea5daf3fe16e4925055d051889822e58ab115aee1aa381d3"
            app_image "lightcraft-0.22.0-linux-x86_64.AppImage", target: "LightCraft.AppImage"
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
