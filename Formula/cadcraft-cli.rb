class CadcraftCli < Formula
    desc "AutoCAD-style 2D/3D CAD application (CLI)."
    homepage "https://github.com/storytold/cadcraft"
    version "0.22.1"

    on_macos do
        url "https://github.com/storytold/cadcraft/releases/download/v0.22.1/cadcraft-cli-0.22.1-macos-universal.zip"
        sha256 "30d12d48a84a1551c99e2b67d4ab0bcd45c612ffc29da9e4e70206cdf4cdba29"
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/cadcraft/releases/download/v0.22.1/cadcraft-0.22.1-linux-aarch64.tar.gz"
            sha256 "c76d5a5e0151a4beda1fc8464d54de926928a5241eb824a2f3d061ce1140baf9"
        else
            url "https://github.com/storytold/cadcraft/releases/download/v0.22.1/cadcraft-0.22.1-linux-x86_64.tar.gz"
            sha256 "591a1f8041c3142cabd25849e2771823ba9490b6f6a485b18eb8595e5c36cd2b"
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
