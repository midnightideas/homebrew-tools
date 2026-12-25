cask "genoffice" do
    version "0.15.549"

    on_macos do
        on_arm do
            url "https://github.com/genspark-ai/genoffice/releases/download/v0.15.549/GenOffice-0.15.549-arm64.dmg"
            sha256 "bf85b06341b4a85d1a7c0e0e74d905e9823474f9001c8e46806642fee268e9ca"
        end
        on_intel do
            url "https://github.com/genspark-ai/genoffice/releases/download/v0.15.549/GenOffice-0.15.549.dmg"
            sha256 "e2f6d2cc6874cf8403edf1c5f96de884fb37b5b00ac19fcd7f9c2250ba1fd8f8"
        end
        app "GenOffice.app"
        zap trash: [
            "~/Library/Application Support/GenOffice",
            "~/Library/Caches/GenOffice",
            "~/Library/Preferences/com.genoffice.app.plist",
        ]
    end

    on_linux do
        depends_on arch: :x86_64
        url "https://github.com/genspark-ai/genoffice/releases/download/v0.15.549/GenOffice-0.15.549.AppImage"
        sha256 "c00c27915843a51b1b6d43d53b201dbf3cce3b24dec2d1b4f050266cd7a27ea0"
        app_image "GenOffice-0.15.549.AppImage", target: "GenOffice.AppImage"
        zap trash: [
            "~/.config/GenOffice",
            "~/.cache/GenOffice",
        ]
    end

    name "GenOffice"
    desc "Open-source AI office suite for docs, sheets, slides, and PDF"
    homepage "https://genoffice.ai/"

    livecheck do
        url :url
        strategy :github_latest
    end
end
