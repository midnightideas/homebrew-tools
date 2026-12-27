cask "genoffice" do
    version "0.15.893"

    on_macos do
        on_arm do
            url "https://github.com/genspark-ai/genoffice/releases/download/v0.15.893/GenOffice-0.15.893-arm64.dmg"
            sha256 "e89fbe152c5be414b9bd1ae6fd696471f521a69710f8bc0a13c6269049457ae0"
        end
        on_intel do
            url "https://github.com/genspark-ai/genoffice/releases/download/v0.15.893/GenOffice-0.15.893.dmg"
            sha256 "4043454953d80249516c7c383b5bbe0cb2bd6f09b45e3bdfcbaf5a0457e89dc2"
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
        url "https://github.com/genspark-ai/genoffice/releases/download/v0.15.893/GenOffice-0.15.893.AppImage"
        sha256 "5fafb80190368d4d6d07bdd973eb8ca1c1d981642b4534e3498b639be8ccc22e"
        app_image "GenOffice-0.15.893.AppImage", target: "GenOffice.AppImage"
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
