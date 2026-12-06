class PhotocraftCli < Formula
    desc "Photoshop-style raster image editor (CLI)."
    homepage "https://github.com/storytold/photocraft"
    version "0.24.1"

    on_macos do
        url "https://github.com/storytold/photocraft/releases/download/v0.24.1/photocraft-cli-0.24.1-macos-universal.zip"
        sha256 "6bb23e6736f00d0afdac67db81ff234f5dc94a1da4ba537b642eb4faaacfebfe"
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/photocraft/releases/download/v0.24.1/photocraft-0.24.1-linux-aarch64.tar.gz"
            sha256 "fe3f0b7a70c440295edfb70ce073c928cb947e92203e36058a3009d8542030bc"
        else
            url "https://github.com/storytold/photocraft/releases/download/v0.24.1/photocraft-0.24.1-linux-x86_64.tar.gz"
            sha256 "4fb3c548c8c1590252e174730659258c03ba31f1272a33ff146685d373720d4f"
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
