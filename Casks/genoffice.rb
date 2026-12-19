cask "genoffice" do
    version "0.14.1121"

    on_macos do
        on_arm do
            url "https://github.com/genspark-ai/genoffice/releases/download/v0.14.1121/GenOffice-0.14.1121-arm64.dmg"
            sha256 "0575abcf78ac6df0d52b8b2d8609d7dcfc305e49ea08abce028a29fbd0b0bf21"
        end
        on_intel do
            url "https://github.com/genspark-ai/genoffice/releases/download/v0.14.1121/GenOffice-0.14.1121.dmg"
            sha256 "26ce8e910a211c983a300950a955bcf8f0a88b2a9e0e482af8a237e9a590c98d"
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
        url "https://github.com/genspark-ai/genoffice/releases/download/v0.14.1121/GenOffice-0.14.1121.AppImage"
        sha256 "abd5d99dcff1fc7ab354b447b8699b80ff7be9f607b9ab32a97076f091395355"
        app_image "GenOffice-0.14.1121.AppImage", target: "GenOffice.AppImage"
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
