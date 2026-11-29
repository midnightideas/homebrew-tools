class LightcraftCli < Formula
    desc "Lightroom-style photo library and raw development (CLI)."
    homepage "https://github.com/storytold/lightcraft"
    version "0.22.0"

    on_macos do
        url "https://github.com/storytold/lightcraft/releases/download/v0.22.0/lightcraft-cli-0.22.0-macos-universal.zip"
        sha256 "ebe8f7f8f8e552d95cb46a5c698c4841e6028430882b5c30f2efed01ea4d6fb0"
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/lightcraft/releases/download/v0.22.0/lightcraft-0.22.0-linux-aarch64.tar.gz"
            sha256 "41a871f04f274eb06c215f91af01efc93b6246b03cf78df6bd5617d735250368"
        else
            url "https://github.com/storytold/lightcraft/releases/download/v0.22.0/lightcraft-0.22.0-linux-x86_64.tar.gz"
            sha256 "103b3178047be768d29f88616308604a3474c305575bd42f922103939f15246c"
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
