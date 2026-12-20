class DesigncraftCli < Formula
    desc "InDesign-style page layout application (CLI)."
    homepage "https://github.com/storytold/designcraft"
    version "0.23.0"

    on_macos do
        url "https://github.com/storytold/designcraft/releases/download/v0.23.0/designcraft-cli-0.23.0-macos-universal.zip"
        sha256 "c8ebd8a51514d32f5947359c9b7acd9d00832525d7448b7ecedddab7d009cabf"
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/designcraft/releases/download/v0.23.0/designcraft-0.23.0-linux-aarch64.tar.gz"
            sha256 "39d7a6bdb8f9835b8eda9e8c1fa27167c4622efc8104265ad9f3bf9d41fdc6d5"
        else
            url "https://github.com/storytold/designcraft/releases/download/v0.23.0/designcraft-0.23.0-linux-x86_64.tar.gz"
            sha256 "571fbaac477cabaf8f4d65a9a03e00d14fd355dbaccbd54107c9c56ded4f5c14"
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
