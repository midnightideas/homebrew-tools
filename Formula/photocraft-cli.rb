class PhotocraftCli < Formula
    desc "Photoshop-style raster image editor (CLI)."
    homepage "https://github.com/storytold/photocraft"
    version "0.24.2"

    on_macos do
        url "https://github.com/storytold/photocraft/releases/download/v0.24.2/photocraft-cli-0.24.2-macos-universal.zip"
        sha256 "4fef8d7f704838a402cf236b46eacf860bcf2274c68dc71d9c6b5691cad6954f"
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/photocraft/releases/download/v0.24.2/photocraft-0.24.2-linux-aarch64.tar.gz"
            sha256 "ef0db69c752ad2485f39acfae181a8ebc7315742867764e4cc54bac34ff11b77"
        else
            url "https://github.com/storytold/photocraft/releases/download/v0.24.2/photocraft-0.24.2-linux-x86_64.tar.gz"
            sha256 "ec4dd0d51abbe89921ceea5af77e6d14f1799ecbac081df30d0eb43670a1276b"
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
