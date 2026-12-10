class FilmcraftCli < Formula
    desc "Premiere-style non-linear video editor (CLI)."
    homepage "https://github.com/storytold/filmcraft"
    version "0.21.1"

    on_macos do
        url "https://github.com/storytold/filmcraft/releases/download/v0.21.1/filmcraft-cli-0.21.1-macos-universal.zip"
        sha256 "97580c16a9ec5f45ca2748fd5d59d689317f947a4776b17a7e236401db877b75"
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/filmcraft/releases/download/v0.21.1/filmcraft-0.21.1-linux-aarch64.tar.gz"
            sha256 "1d4904136260dc566dc7335a7d7f2c101ba52f455aca1e43f45c2651dc296432"
        else
            url "https://github.com/storytold/filmcraft/releases/download/v0.21.1/filmcraft-0.21.1-linux-x86_64.tar.gz"
            sha256 "899e882e0b09ecbb7f3903b3babc61e774fb9c517074e3f0c47afb1b91b9a172"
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
