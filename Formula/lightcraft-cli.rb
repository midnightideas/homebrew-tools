class LightcraftCli < Formula
    desc "Lightroom-style photo library and raw development (CLI)."
    homepage "https://github.com/storytold/lightcraft"
    version "0.23.0"

    on_macos do
        url "https://github.com/storytold/lightcraft/releases/download/v0.23.0/lightcraft-cli-0.23.0-macos-universal.zip"
        sha256 "bfbc70891314a1f6486d23c1e2f0264d3b6b294cd0531041be4097fadc76b0ba"
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/lightcraft/releases/download/v0.23.0/lightcraft-0.23.0-linux-aarch64.tar.gz"
            sha256 "16a5f003f32078f1d626a979689ddf0346c09ea2f4ee377228dac57d1f6f65d5"
        else
            url "https://github.com/storytold/lightcraft/releases/download/v0.23.0/lightcraft-0.23.0-linux-x86_64.tar.gz"
            sha256 "228e148d98f8efc39ff762b5266d44aea65a302778018f871b617c5ce017f16b"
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
