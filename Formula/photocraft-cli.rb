class PhotocraftCli < Formula
    desc "Photoshop-style raster image editor (CLI)."
    homepage "https://github.com/storytold/photocraft"
    version "0.24.4"

    on_macos do
        url "https://github.com/storytold/photocraft/releases/download/v0.24.4/photocraft-cli-0.24.4-macos-universal.zip"
        sha256 "1d9096c43edf85e2b039dc4fefa22ebe38e2e82eab4e9713f7ea1e2d4b7e7751"
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/photocraft/releases/download/v0.24.4/photocraft-0.24.4-linux-aarch64.tar.gz"
            sha256 "86d2bbedeaef9adf3ac91459baf2a008b3fe0c82a49c376ef6b8d65a837dcdcb"
        else
            url "https://github.com/storytold/photocraft/releases/download/v0.24.4/photocraft-0.24.4-linux-x86_64.tar.gz"
            sha256 "fccac1da4b04a7e851b205a8dab3c0b7e5ff86dbea2d9a94f361feedb88c5973"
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
