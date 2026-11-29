class FilmcraftCli < Formula
    desc "Premiere-style non-linear video editor (CLI)."
    homepage "https://github.com/storytold/filmcraft"
    version "0.21.0"

    on_macos do
        url "https://github.com/storytold/filmcraft/releases/download/v0.21.0/filmcraft-cli-0.21.0-macos-universal.zip"
        sha256 "edabb29c2e2ff310e34fde6507283d2f56bda784231ac487719c2f755bfe0085"
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/filmcraft/releases/download/v0.21.0/filmcraft-0.21.0-linux-aarch64.tar.gz"
            sha256 "4ecac95cf69162bcf1d6e1b4742ff971754255a2b4ead7754eac2228df20da7e"
        else
            url "https://github.com/storytold/filmcraft/releases/download/v0.21.0/filmcraft-0.21.0-linux-x86_64.tar.gz"
            sha256 "4023f8c864ee2bf9b66319cd5b6e719e66c5f49b892720ae78bf62253af8d39d"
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
