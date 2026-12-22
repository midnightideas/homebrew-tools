cask "genoffice" do
    version "0.15.259"

    on_macos do
        on_arm do
            url "https://github.com/genspark-ai/genoffice/releases/download/v0.15.259/GenOffice-0.15.259-arm64.dmg"
            sha256 "16da0db563a125cb26c2a1019d23fe5fe6b98e4d18f764c525cede3aa897f368"
        end
        on_intel do
            url "https://github.com/genspark-ai/genoffice/releases/download/v0.15.259/GenOffice-0.15.259.dmg"
            sha256 "5160cbe179e4173a8a13adf7f917a2759f81dfe51ede17726b18882c29c93e10"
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
        url "https://github.com/genspark-ai/genoffice/releases/download/v0.15.259/GenOffice-0.15.259.AppImage"
        sha256 "3d73c4b778f25c7542128538195ceea93ad8dd95233abaa464f747e32a3214be"
        app_image "GenOffice-0.15.259.AppImage", target: "GenOffice.AppImage"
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
