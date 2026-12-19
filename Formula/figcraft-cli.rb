class FigcraftCli < Formula
    desc "Figma-style collaborative design and prototyping tool (CLI)."
    homepage "https://github.com/storytold/figcraft"
    version "0.21.0"

    on_macos do
        url "https://github.com/storytold/figcraft/releases/download/v0.21.0/figcraft-cli-0.21.0-macos-universal.zip"
        sha256 "e07575ec28a6d822f2233983c6024c3457c151a453e27b486255443e1289a21f"
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/figcraft/releases/download/v0.21.0/figcraft-0.21.0-linux-aarch64.tar.gz"
            sha256 "f289aa79c0720b2979a54aa8b8886fe1a7b86017c3d3ad086c16c6a6ca5fcd75"
        else
            url "https://github.com/storytold/figcraft/releases/download/v0.21.0/figcraft-0.21.0-linux-x86_64.tar.gz"
            sha256 "89efe1ee3cfdd1db99afe319428045041509a1dec1e64addcdd3e06662e567b7"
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
