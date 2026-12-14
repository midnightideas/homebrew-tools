cask "genoffice" do
    version "0.14.835"

    on_macos do
        on_arm do
            url "https://github.com/genspark-ai/genoffice/releases/download/v0.14.835/GenOffice-0.14.835-arm64.dmg"
            sha256 "00b6a1939b6f44f1f75675935112caa4bbf16321ca1d3ef2abf559b97879cf06"
        end
        on_intel do
            url "https://github.com/genspark-ai/genoffice/releases/download/v0.14.835/GenOffice-0.14.835.dmg"
            sha256 "edf4eab555e30c87ece7badf39bc2ef9721f237bf58eb58db9e477d1b2da7c81"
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
        url "https://github.com/genspark-ai/genoffice/releases/download/v0.14.835/GenOffice-0.14.835.AppImage"
        sha256 "66e3f26eefca65d77e7ff81b7765dbd0b2a61277ec53e8a99852ec857f170027"
        app_image "GenOffice-0.14.835.AppImage", target: "GenOffice.AppImage"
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
