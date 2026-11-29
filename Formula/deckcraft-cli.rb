class DeckcraftCli < Formula
    desc "PowerPoint-style presentation builder (CLI)."
    homepage "https://github.com/storytold/deckcraft"
    version "0.20.0"

    on_macos do
        url "https://github.com/storytold/deckcraft/releases/download/v0.20.0/deckcraft-cli-0.20.0-macos-universal.zip"
        sha256 "bf4bbf5e44cc6f764c6ef8b6c1aad1479e7ea10871177b0aee752aeeec567dc0"
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/deckcraft/releases/download/v0.20.0/deckcraft-0.20.0-linux-aarch64.tar.gz"
            sha256 "f0a66c96490484d99cdcd1c2079ee378551e45171f12e1e54beb3b8387b8fea4"
        else
            url "https://github.com/storytold/deckcraft/releases/download/v0.20.0/deckcraft-0.20.0-linux-x86_64.tar.gz"
            sha256 "3ba276cb994b598aa20dfc3d32aaa39a025deeac59aeaba2c55c120b07d920c8"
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
