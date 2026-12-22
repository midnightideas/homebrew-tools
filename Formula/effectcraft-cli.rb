class EffectcraftCli < Formula
    desc "After Effects-style motion graphics and compositing (CLI)."
    homepage "https://github.com/storytold/effectcraft"
    version "0.27.0"

    on_macos do
        url "https://github.com/storytold/effectcraft/releases/download/v0.27.0/effectcraft-cli-0.27.0-macos-universal.zip"
        sha256 "b09123f6c7e2e2a1fcc43ce07b43ea93b2a79948e531b61f0f531d587a1c49d6"
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/effectcraft/releases/download/v0.27.0/effectcraft-0.27.0-linux-aarch64.tar.gz"
            sha256 "68d91e20820680220d8d4a90dbd1f7d54fbe3a2b7387e457b4aa7b22baec42d4"
        else
            url "https://github.com/storytold/effectcraft/releases/download/v0.27.0/effectcraft-0.27.0-linux-x86_64.tar.gz"
            sha256 "dc9374a70cc151a4a00ceea2dbfa0e90181c6fa89d74d111890794a62c0cb285"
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
