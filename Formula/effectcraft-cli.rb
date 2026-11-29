class EffectcraftCli < Formula
    desc "After Effects-style motion graphics and compositing (CLI)."
    homepage "https://github.com/storytold/effectcraft"
    version "0.26.0"

    on_macos do
        url "https://github.com/storytold/effectcraft/releases/download/v0.26.0/effectcraft-cli-0.26.0-macos-universal.zip"
        sha256 "07bab56824ada3801cefee396beb901b275196fcbe9da80dc967744dc1703a90"
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/effectcraft/releases/download/v0.26.0/effectcraft-0.26.0-linux-aarch64.tar.gz"
            sha256 "4a91cf28ab393173e5fee65db7d83b35ca0bf7ac2fa9d1294217603d12973fce"
        else
            url "https://github.com/storytold/effectcraft/releases/download/v0.26.0/effectcraft-0.26.0-linux-x86_64.tar.gz"
            sha256 "d176035efd5abb0a8b55e387504aa9cf71d00b4fbd562d20f68fadf6fec73757"
        end
    end

    def install
        if OS.mac?
            bin.install "#{name}"
        else
            bin.install "bin/#{name}"
        end
    end

    test do
        assert_predicate bin/"#{name}", :exist?
    end

    livecheck do
        url :url
        strategy :github_latest
    end
end
