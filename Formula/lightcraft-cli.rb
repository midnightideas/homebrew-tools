class LightcraftCli < Formula
    desc "Lightroom-style photo library and raw development (CLI)."
    homepage "https://github.com/storytold/lightcraft"
    version "0.24.0"

    on_macos do
        url "https://github.com/storytold/lightcraft/releases/download/v0.24.0/lightcraft-cli-0.24.0-macos-universal.zip"
        sha256 "86146f61052007796b433d8e8e06a5de44379bbfa70c9699af7afe283fcfad53"
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/lightcraft/releases/download/v0.24.0/lightcraft-0.24.0-linux-aarch64.tar.gz"
            sha256 "74c41413b6868378f25ba60af743db70a5c0ebb4d58be9f97b0e8441b02e0cc9"
        else
            url "https://github.com/storytold/lightcraft/releases/download/v0.24.0/lightcraft-0.24.0-linux-x86_64.tar.gz"
            sha256 "d350154b80d9f28b03f3f7df3d3d252c425a5934005fcee23aed6d1609739f87"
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
