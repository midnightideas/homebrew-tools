class PhotocraftCli < Formula
    desc "Photoshop-style raster image editor (CLI)."
    homepage "https://github.com/storytold/photocraft"
    version "0.24.6"

    on_macos do
        url "https://github.com/storytold/photocraft/releases/download/v0.24.6/photocraft-cli-0.24.6-macos-universal.zip"
        sha256 "5550efeeae6c8998746de67816a5ad5d350a0ac9db20456f6da773810fbf530a"
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/photocraft/releases/download/v0.24.6/photocraft-0.24.6-linux-aarch64.tar.gz"
            sha256 "329099cdee20a8bb7938d80e80cf1d19c0b70be1ba359d653aaeb598bad44e7f"
        else
            url "https://github.com/storytold/photocraft/releases/download/v0.24.6/photocraft-0.24.6-linux-x86_64.tar.gz"
            sha256 "b4fe2594df1481a3c24348ecfaab2611e8594f757373b70975f5802635a27859"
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
