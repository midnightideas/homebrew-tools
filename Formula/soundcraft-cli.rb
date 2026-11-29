class SoundcraftCli < Formula
    desc "Pro Tools-style digital audio workstation (CLI)."
    homepage "https://github.com/storytold/soundcraft"
    version "0.21.0"

    on_macos do
        url "https://github.com/storytold/soundcraft/releases/download/v0.21.0/soundcraft-cli-0.21.0-macos-universal.zip"
        sha256 "8f765ae92917254b5231d75e89acf903f7258f23d1604305385fbe93efcdb6a7"
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/soundcraft/releases/download/v0.21.0/soundcraft-0.21.0-linux-aarch64.tar.gz"
            sha256 "82959ccc812deb78e841d362047f18cd67318a54b3984c7aeb66508e52b6a9e5"
        else
            url "https://github.com/storytold/soundcraft/releases/download/v0.21.0/soundcraft-0.21.0-linux-x86_64.tar.gz"
            sha256 "865c004305f8704fc5568b94a28db6f6ce5c2809a0a3ce34a02f62c07fdacf98"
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
