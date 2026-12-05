class PdfcraftCli < Formula
    desc "Acrobat-style PDF viewer and editor (CLI)."
    homepage "https://github.com/storytold/pdfcraft"
    version "0.23.2"

    on_macos do
        url "https://github.com/storytold/pdfcraft/releases/download/v0.23.2/pdfcraft-cli-0.23.2-macos-universal.zip"
        sha256 "f071830bfe1db6511787296131abba08a6ba450a1871da2c10fe7b6377141bf4"
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/pdfcraft/releases/download/v0.23.2/pdfcraft-0.23.2-linux-aarch64.tar.gz"
            sha256 "77a7de0e073891b60b47f114aca292762fcd98e78b4cdb4eb06fa742284ef5f3"
        else
            url "https://github.com/storytold/pdfcraft/releases/download/v0.23.2/pdfcraft-0.23.2-linux-x86_64.tar.gz"
            sha256 "82285d45bd9ca450ac4531328d45bb25f1a6063ce9a8ef3e80ca76578ea4857e"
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
