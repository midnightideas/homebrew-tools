cask "onlykey" do
    version "6.0.0"

    depends_on :macos

    on_macos do
        url "https://github.com/trustcrypto/OnlyKey-App/releases/download/v6.0.0/OnlyKey_6.0.0.dmg"
        sha256 "4a3d6ed88039cc97b7a1b328d1ee3da9ada06832b4b29a69159be29ef7a003f4"
        app "OnlyKey App.app"
        zap trash: [
            "~/Library/Application Support/OnlyKey",
            "~/Library/LaunchAgents/to.crp.onlykey.plist",
        ]
    end

    name "OnlyKey App"
    desc "Set up and configure your OnlyKey hardware device"
    homepage "https://github.com/trustcrypto/OnlyKey-App"

    livecheck do
        url :url
        strategy :github_latest
    end
end
