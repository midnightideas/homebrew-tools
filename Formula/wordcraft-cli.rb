class WordcraftCli < Formula
    desc "Word-style word processor CLI for .docx files"
    homepage "https://github.com/storytold/wordcraft"
    version "0.21.0"

    on_macos do
        url "https://github.com/storytold/wordcraft/releases/download/v0.21.0/wordcraft-cli-0.21.0-macos-universal.zip"
        sha256 "10affbdc798ba17bd5d136422ac94d460fe006fa738412f2d0fcc76b387dcfd0"
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/wordcraft/releases/download/v0.21.0/wordcraft-0.21.0-linux-aarch64.tar.gz"
            sha256 "ccc5fe7b0b705c13dd7ab136f16a62689f58a7abbd85f3f98da9735488b3b0be"
        else
            url "https://github.com/storytold/wordcraft/releases/download/v0.21.0/wordcraft-0.21.0-linux-x86_64.tar.gz"
            sha256 "c2528a92a18eed37bd19439323cf86fb67d05088b5c9ef925a5105c2e9b5dde7"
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
