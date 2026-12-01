class VectorcraftCli < Formula
    desc "Illustrator-style vector editor (CLI)."
    homepage "https://github.com/storytold/vectorcraft"
    version "0.25.1"

    on_macos do
        url "https://github.com/storytold/vectorcraft/releases/download/v0.25.1/vectorcraft-cli-0.25.1-macos-universal.zip"
        sha256 "64afc7dc95b101957ca21b1447ddc6bf73aa09d00260ac2099dcd818d82ccb0c"
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/vectorcraft/releases/download/v0.25.1/vectorcraft-0.25.1-linux-aarch64.tar.gz"
            sha256 "18f5d6533fa141bc18eba69b7005a9ca6e3535e14f14469bd4271317d1814000"
        else
            url "https://github.com/storytold/vectorcraft/releases/download/v0.25.1/vectorcraft-0.25.1-linux-x86_64.tar.gz"
            sha256 "cb648713829a93ba2052110603d9e96f1f61041c39e21c555e3c18b60efe2df4"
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
