class PdfcraftCli < Formula
    desc "Acrobat-style PDF viewer and editor (CLI)."
    homepage "https://github.com/storytold/pdfcraft"
    version "0.23.0"

    on_macos do
        url "https://github.com/storytold/pdfcraft/releases/download/v0.23.0/pdfcraft-cli-0.23.0-macos-universal.zip"
        sha256 "1e520297cd49dd7f050ffda7ce013ee8627bdc849ab34f6d3447524b0772e33e"
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/pdfcraft/releases/download/v0.23.0/pdfcraft-0.23.0-linux-aarch64.tar.gz"
            sha256 "e8b6c48fe9d2651db5aa317d73292067b4f05eec4e2261773e814e2ca593abe6"
        else
            url "https://github.com/storytold/pdfcraft/releases/download/v0.23.0/pdfcraft-0.23.0-linux-x86_64.tar.gz"
            sha256 "4ede3dbc965cb7c7a51392a838cef0551f1737b1d8a4b918e6d1bbd88374e4bc"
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
