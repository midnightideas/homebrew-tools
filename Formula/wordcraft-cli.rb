class WordcraftCli < Formula
    desc "Word-style word processor CLI for .docx files"
    homepage "https://github.com/storytold/wordcraft"
    version "0.20.2"

    on_macos do
        url "https://github.com/storytold/wordcraft/releases/download/v0.20.2/wordcraft-cli-0.20.2-macos-universal.zip"
        sha256 "fe1eb0b997a12a5d21b9c5b1d8f67254ef26345026ca778d6f15b28279368977"
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/wordcraft/releases/download/v0.20.2/wordcraft-0.20.2-linux-aarch64.tar.gz"
            sha256 "cc0e304576cfc5da76abf690736401f1a6d89edcca015fc7069a4a95a382281b"
        else
            url "https://github.com/storytold/wordcraft/releases/download/v0.20.2/wordcraft-0.20.2-linux-x86_64.tar.gz"
            sha256 "90052c33b18bedfbbb1c767b1a2a9621be210aefa13804f2ca589591b659339a"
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
