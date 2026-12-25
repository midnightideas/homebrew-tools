class WordcraftCli < Formula
    desc "Word-style word processor CLI for .docx files"
    homepage "https://github.com/storytold/wordcraft"
    version "0.22.0"

    on_macos do
        url "https://github.com/storytold/wordcraft/releases/download/v0.22.0/wordcraft-cli-0.22.0-macos-universal.zip"
        sha256 "931a40ef3999a34d699b1cc0c8aa84b5458c7a0d11c08d15d9273febdda62d46"
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/wordcraft/releases/download/v0.22.0/wordcraft-0.22.0-linux-aarch64.tar.gz"
            sha256 "dd4889b9b2feeea6515319d38c1a5137030a5fa758e5cd7c9fed003fed7353da"
        else
            url "https://github.com/storytold/wordcraft/releases/download/v0.22.0/wordcraft-0.22.0-linux-x86_64.tar.gz"
            sha256 "44e619c10939af38dc94b10a5092f3d427899b1dafad6119a5b82aea800d6293"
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
