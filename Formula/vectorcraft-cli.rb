class VectorcraftCli < Formula
    desc "Illustrator-style vector editor (CLI)."
    homepage "https://github.com/storytold/vectorcraft"
    version "0.25.3"

    on_macos do
        url "https://github.com/storytold/vectorcraft/releases/download/v0.25.3/vectorcraft-cli-0.25.3-macos-universal.zip"
        sha256 "b5ade5891b24b27aed8a4f854d8a06fe95c24c2031d334a6e579f82bd0fc3631"
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/vectorcraft/releases/download/v0.25.3/vectorcraft-0.25.3-linux-aarch64.tar.gz"
            sha256 "1a6870e40c46d8ba08aa9fb3a9bf5ba0e7ae826dc43269b8a72a013fa3292b22"
        else
            url "https://github.com/storytold/vectorcraft/releases/download/v0.25.3/vectorcraft-0.25.3-linux-x86_64.tar.gz"
            sha256 "e7c331b266273792843144bbbda589ad95cdbcb79c210ff33d5e10ff353995f1"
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
