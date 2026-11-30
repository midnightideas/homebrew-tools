class FigcraftCli < Formula
    desc "Figma-style collaborative design and prototyping tool (CLI)."
    homepage "https://github.com/storytold/figcraft"
    version "0.19.0"

    on_macos do
        url "https://github.com/storytold/figcraft/releases/download/v0.19.0/figcraft-cli-0.19.0-macos-universal.zip"
        sha256 "435a282994cbcdb35d6dfbf9d52e303fce7b3ab47ed21b8759723704d1a546e7"
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/figcraft/releases/download/v0.19.0/figcraft-0.19.0-linux-aarch64.tar.gz"
            sha256 "72bc333c62bfd53997e82a4e6ce01bbc309549b24c3da2345f48e6960eaac2e8"
        else
            url "https://github.com/storytold/figcraft/releases/download/v0.19.0/figcraft-0.19.0-linux-x86_64.tar.gz"
            sha256 "fd640e7b3af81a5a8661c808f353ce4f0902d2e05af111f61af9e8d603433b60"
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
