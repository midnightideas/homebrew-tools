class CadcraftCli < Formula
    desc "AutoCAD-style 2D/3D CAD application (CLI)."
    homepage "https://github.com/storytold/cadcraft"
    version "0.21.0"

    on_macos do
        url "https://github.com/storytold/cadcraft/releases/download/v0.21.0/cadcraft-cli-0.21.0-macos-universal.zip"
        sha256 "18419d96cc384c04c1939c35e3e73fd1958f195440a36d67004469122ff4b202"
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/cadcraft/releases/download/v0.21.0/cadcraft-0.21.0-linux-aarch64.tar.gz"
            sha256 "30bef41575004048383aaa0c41009aadc2413dc34ae816d288262d5fb3a515f7"
        else
            url "https://github.com/storytold/cadcraft/releases/download/v0.21.0/cadcraft-0.21.0-linux-x86_64.tar.gz"
            sha256 "b636a7e7e5a417f3f3425167013b848a9829b961f21372603654a5523524dff4"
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
