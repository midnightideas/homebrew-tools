class PdfcraftCli < Formula
    desc "Acrobat-style PDF viewer and editor (CLI)."
    homepage "https://github.com/storytold/pdfcraft"
    version "0.23.1"

    on_macos do
        url "https://github.com/storytold/pdfcraft/releases/download/v0.23.1/pdfcraft-cli-0.23.1-macos-universal.zip"
        sha256 "f1901ffece315319002e7e90bfb3ceba514e6169b015d517f50a3dbb64806f3f"
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/pdfcraft/releases/download/v0.23.1/pdfcraft-0.23.1-linux-aarch64.tar.gz"
            sha256 "04c6105954c2d86f9a0190cfcdc2fa54abaa650b3752969257af7aa148d650a2"
        else
            url "https://github.com/storytold/pdfcraft/releases/download/v0.23.1/pdfcraft-0.23.1-linux-x86_64.tar.gz"
            sha256 "cba2b9f42538ed808bd07e3a4f526d7ebbd73a3f695b0b5d49232eefc8cd9435"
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
