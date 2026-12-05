cask "genoffice" do
    version "0.14.96"

    on_macos do
        on_arm do
            url "https://github.com/genspark-ai/genoffice/releases/download/v0.14.96/GenOffice-0.14.96-arm64.dmg"
            sha256 "055bfd8924c9b0715b8605b01386fb01f54fe4ab3ac59fc756e2a6db5de1be49"
        end
        on_intel do
            url "https://github.com/genspark-ai/genoffice/releases/download/v0.14.96/GenOffice-0.14.96.dmg"
            sha256 "ec4dda6d0fa6e3acb039069d12400bc7cc990d69151041a9a4f0e5f27dc3f1ad"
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
        url "https://github.com/genspark-ai/genoffice/releases/download/v0.14.96/GenOffice-0.14.96.AppImage"
        sha256 "3806b88475ff8c1a622cdca1a07e3de404744488f41907a66d306a34046be42c"
        app_image "GenOffice-0.14.96.AppImage", target: "GenOffice.AppImage"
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
