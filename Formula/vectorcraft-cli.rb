class VectorcraftCli < Formula
    desc "Illustrator-style vector editor (CLI)."
    homepage "https://github.com/storytold/vectorcraft"
    version "0.25.2"

    on_macos do
        url "https://github.com/storytold/vectorcraft/releases/download/v0.25.2/vectorcraft-cli-0.25.2-macos-universal.zip"
        sha256 "8961ff1b74fe508cd115a860e48d1697167eeb8e3b8e66e477c37d09837a5607"
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/vectorcraft/releases/download/v0.25.2/vectorcraft-0.25.2-linux-aarch64.tar.gz"
            sha256 "2abdb2e96884b3a0ff21716a652544b95e2b14ef6dff8b6e726b475ac3fb3c2a"
        else
            url "https://github.com/storytold/vectorcraft/releases/download/v0.25.2/vectorcraft-0.25.2-linux-x86_64.tar.gz"
            sha256 "41d607979bdbe012f8cd601ea23762123026a4db0ed4471aaee82d1146331037"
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
