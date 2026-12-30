class PhotocraftCli < Formula
    desc "Photoshop-style raster image editor (CLI)."
    homepage "https://github.com/storytold/photocraft"
    version "0.25.0"

    on_macos do
        url "https://github.com/storytold/photocraft/releases/download/v0.25.0/photocraft-cli-0.25.0-macos-universal.zip"
        sha256 "31c7461aa5e13f9af83cf74a3ed27e56e3428022d7e29f8ea6493c740ad89972"
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/photocraft/releases/download/v0.25.0/photocraft-0.25.0-linux-aarch64.tar.gz"
            sha256 "0753be65ebcd8dff09de01ce4498232b17230e88925f7094bcd16e9f1fb0d79e"
        else
            url "https://github.com/storytold/photocraft/releases/download/v0.25.0/photocraft-0.25.0-linux-x86_64.tar.gz"
            sha256 "3fa2fd2bd61b9ed7703b2a7fabf7fe374d3dbf2318388fcf30605d076392038c"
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
