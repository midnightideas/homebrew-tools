cask "genoffice" do
    version "0.14.953"

    on_macos do
        on_arm do
            url "https://github.com/genspark-ai/genoffice/releases/download/v0.14.953/GenOffice-0.14.953-arm64.dmg"
            sha256 "592e028a9b363f6ff1b11b145d924a417452fb7df0b4b0ca4e4053cc59775cda"
        end
        on_intel do
            url "https://github.com/genspark-ai/genoffice/releases/download/v0.14.953/GenOffice-0.14.953.dmg"
            sha256 "b32aae189592a7721afd2399455302e5cf7e7c9b6a96973101269440d5c4cdd1"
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
        url "https://github.com/genspark-ai/genoffice/releases/download/v0.14.953/GenOffice-0.14.953.AppImage"
        sha256 "36b6d415847e996ce6b54ff193f57464f42a012ca50cb91cf6626eb2b550bf53"
        app_image "GenOffice-0.14.953.AppImage", target: "GenOffice.AppImage"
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
