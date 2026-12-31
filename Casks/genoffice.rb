cask "genoffice" do
    version "0.15.1296"

    on_macos do
        on_arm do
            url "https://github.com/genspark-ai/genoffice/releases/download/v0.15.1296/GenOffice-0.15.1296-arm64.dmg"
            sha256 "35e06c888c1b27ec593d3ac1d18f47f3d40d711d0940a1d98d7b91efcc0235ff"
        end
        on_intel do
            url "https://github.com/genspark-ai/genoffice/releases/download/v0.15.1296/GenOffice-0.15.1296.dmg"
            sha256 "30be94b0677448ceb47f6d76c24b470736f91722757f129ea062a4c64eb99824"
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
        url "https://github.com/genspark-ai/genoffice/releases/download/v0.15.1296/GenOffice-0.15.1296.AppImage"
        sha256 "5c80e487abc2c66132af81882d74776ea587b48e0ba7bfa43180e1144bb5326c"
        app_image "GenOffice-0.15.1296.AppImage", target: "GenOffice.AppImage"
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
