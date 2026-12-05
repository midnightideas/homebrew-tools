class WordcraftCli < Formula
    desc "Word-style word processor CLI for .docx files"
    homepage "https://github.com/storytold/wordcraft"
    version "0.20.1"

    on_macos do
        url "https://github.com/storytold/wordcraft/releases/download/v0.20.1/wordcraft-cli-0.20.1-macos-universal.zip"
        sha256 "939bcb44ba1530862e772e3733d99973206078add13b363b9db0d4f7c9d02f6d"
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/wordcraft/releases/download/v0.20.1/wordcraft-0.20.1-linux-aarch64.tar.gz"
            sha256 "88143a81ffb190cf7885ad14cb441e06d9bc749c20f673cc01195e5782391683"
        else
            url "https://github.com/storytold/wordcraft/releases/download/v0.20.1/wordcraft-0.20.1-linux-x86_64.tar.gz"
            sha256 "346ef3944f238783afbaff5eb4f48cda1a01a2429505b3b4104a5b40eeb8cfb2"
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
