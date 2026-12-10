cask "genoffice" do
    version "0.14.625"

    on_macos do
        on_arm do
            url "https://github.com/genspark-ai/genoffice/releases/download/v0.14.625/GenOffice-0.14.625-arm64.dmg"
            sha256 "b9ec2491c734e604da09437be18a00c119bcd9540f7e99bdd6b6756f0f1d125d"
        end
        on_intel do
            url "https://github.com/genspark-ai/genoffice/releases/download/v0.14.625/GenOffice-0.14.625.dmg"
            sha256 "64da1fc09717455bba412c8cbdefe69edc8c3d5e88cebe439ae45871832f15b2"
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
        url "https://github.com/genspark-ai/genoffice/releases/download/v0.14.625/GenOffice-0.14.625.AppImage"
        sha256 "c8bc3d8011a5c9e25652ce54e364e859aeeb4bd018bd87dcdd87b6bdd358e204"
        app_image "GenOffice-0.14.625.AppImage", target: "GenOffice.AppImage"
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
