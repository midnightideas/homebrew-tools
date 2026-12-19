class VectorcraftCli < Formula
    desc "Illustrator-style vector editor (CLI)."
    homepage "https://github.com/storytold/vectorcraft"
    version "0.26.0"

    on_macos do
        url "https://github.com/storytold/vectorcraft/releases/download/v0.26.0/vectorcraft-cli-0.26.0-macos-universal.zip"
        sha256 "10a773d0fe76f002b8636823c1a4b1018235e650273530e0c2fe3c782de72b0e"
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/vectorcraft/releases/download/v0.26.0/vectorcraft-0.26.0-linux-aarch64.tar.gz"
            sha256 "1fe0ce226ff060a694762975246077a7e8f7aa31dd84241a8fd81adcc60417bc"
        else
            url "https://github.com/storytold/vectorcraft/releases/download/v0.26.0/vectorcraft-0.26.0-linux-x86_64.tar.gz"
            sha256 "46af105429dbf799e1150123ed19e40c546ecfe2a77a9b790a29b7438ce48691"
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
