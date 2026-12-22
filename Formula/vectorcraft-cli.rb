class VectorcraftCli < Formula
    desc "Illustrator-style vector editor (CLI)."
    homepage "https://github.com/storytold/vectorcraft"
    version "0.27.0"

    on_macos do
        url "https://github.com/storytold/vectorcraft/releases/download/v0.27.0/vectorcraft-cli-0.27.0-macos-universal.zip"
        sha256 "b9ec8f70eeb06ce7f3cab01f6018d52cab72d0b0c2f3839ab284138ab82b3329"
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/vectorcraft/releases/download/v0.27.0/vectorcraft-0.27.0-linux-aarch64.tar.gz"
            sha256 "1a4a3195b8cc8e9a141ad398745ccd4326cb928d5a3fb64200eb3defd7e10ef8"
        else
            url "https://github.com/storytold/vectorcraft/releases/download/v0.27.0/vectorcraft-0.27.0-linux-x86_64.tar.gz"
            sha256 "1d1beaa36fb701c503a2b4973bd9d9a402f355779b6b688e3755a8483a2e18f7"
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
