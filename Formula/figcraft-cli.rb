class FigcraftCli < Formula
    desc "Figma-style collaborative design and prototyping tool (CLI)."
    homepage "https://github.com/storytold/figcraft"
    version "0.20.0"

    on_macos do
        url "https://github.com/storytold/figcraft/releases/download/v0.20.0/figcraft-cli-0.20.0-macos-universal.zip"
        sha256 "18afa7cce8e246f7c4e243cb190f4238d6cf29cb74e49a9e9dde4afad6e589bd"
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/figcraft/releases/download/v0.20.0/figcraft-0.20.0-linux-aarch64.tar.gz"
            sha256 "c14da02822b499776fe6f7da23a2c908ca6037622d86f37e4e25a3e316d678fa"
        else
            url "https://github.com/storytold/figcraft/releases/download/v0.20.0/figcraft-0.20.0-linux-x86_64.tar.gz"
            sha256 "f94ac94d4415ed53d8807207d9cc4506162fec7dd57809c4a19904457f2af826"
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
