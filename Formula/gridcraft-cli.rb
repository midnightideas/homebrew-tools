class GridcraftCli < Formula
    desc "Excel-style spreadsheet application (CLI)."
    homepage "https://github.com/storytold/gridcraft"
    version "0.20.0"

    on_macos do
        url "https://github.com/storytold/gridcraft/releases/download/v0.20.0/gridcraft-cli-0.20.0-macos-universal.zip"
        sha256 "bc35bdc767ee4e058688d4c96b70946163bfb2ed5aea009af6d9521d2b14f9cd"
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/gridcraft/releases/download/v0.20.0/gridcraft-0.20.0-linux-aarch64.tar.gz"
            sha256 "34afda8d11522185d13c54e2ca9d6d7d28d54be5c1e1894ab90fd928c36bcf53"
        else
            url "https://github.com/storytold/gridcraft/releases/download/v0.20.0/gridcraft-0.20.0-linux-x86_64.tar.gz"
            sha256 "c990bb81168d50382ac5194b09cb93db4cd37a21ccd517c190f5557f57233165"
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
