class DesigncraftCli < Formula
    desc "InDesign-style page layout application (CLI)."
    homepage "https://github.com/storytold/designcraft"
    version "0.22.0"

    on_macos do
        url "https://github.com/storytold/designcraft/releases/download/v0.22.0/designcraft-cli-0.22.0-macos-universal.zip"
        sha256 "f960151bfabac87b6aa413a7ebe92722127db3c9ce2d02b2b6353627ef0e5680"
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/designcraft/releases/download/v0.22.0/designcraft-0.22.0-linux-aarch64.tar.gz"
            sha256 "a560d4197e153dbcccc2ed69ac448db7f54a2f615aa31ef0ae4a5b2ce9b03a04"
        else
            url "https://github.com/storytold/designcraft/releases/download/v0.22.0/designcraft-0.22.0-linux-x86_64.tar.gz"
            sha256 "cef3956cbbd4df1087bc845200e59e5c478666a40b1829d4b96592e007fd9ba6"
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
