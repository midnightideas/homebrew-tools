class VectorcraftCli < Formula
    desc "Illustrator-style vector editor (CLI)."
    homepage "https://github.com/storytold/vectorcraft"
    version "0.25.0"

    on_macos do
        url "https://github.com/storytold/vectorcraft/releases/download/v0.25.0/vectorcraft-cli-0.25.0-macos-universal.zip"
        sha256 "2863744a56d188fc1fc13967497051ef74441cbe66e93ceb1aff31e1afa8da6b"
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/vectorcraft/releases/download/v0.25.0/vectorcraft-0.25.0-linux-aarch64.tar.gz"
            sha256 "fff37d3648f4d28a278adea7a536d85a8d9fa83e3b372d651279c5f43a54ac69"
        else
            url "https://github.com/storytold/vectorcraft/releases/download/v0.25.0/vectorcraft-0.25.0-linux-x86_64.tar.gz"
            sha256 "0d7c5b6676363e6bde4f55d90e8ad22e229790e17b6ef0867c4ac31b207c40e0"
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
