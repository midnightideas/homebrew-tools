class DeckcraftCli < Formula
    desc "PowerPoint-style presentation builder (CLI)."
    homepage "https://github.com/storytold/deckcraft"
    version "0.21.0"

    on_macos do
        url "https://github.com/storytold/deckcraft/releases/download/v0.21.0/deckcraft-cli-0.21.0-macos-universal.zip"
        sha256 "a757ee8e2c6abbe29ceff53d4b2945511dd8a2bb27c3772d4602fab63fb082a3"
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/deckcraft/releases/download/v0.21.0/deckcraft-0.21.0-linux-aarch64.tar.gz"
            sha256 "3dd23f9e44a1aa2e45976d81ad7e3b2ef3ce1aff6f7a6984ee101d2adf668ab5"
        else
            url "https://github.com/storytold/deckcraft/releases/download/v0.21.0/deckcraft-0.21.0-linux-x86_64.tar.gz"
            sha256 "d2a1687892d614aa22e727b9b90d459ce563fc2709c7a3f47462cf70e164a65e"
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
