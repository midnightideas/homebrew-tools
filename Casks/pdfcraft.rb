cask "pdfcraft" do
    version "0.23.1"

    on_macos do
        url "https://github.com/storytold/pdfcraft/releases/download/v0.23.1/pdfcraft-0.23.1-macos-universal.dmg"
        sha256 "291fea632b2f1acecc9e8830ad6807a47a014f626c78aed5f06d99cbfad60fe1"
        app "PdfCraft.app"
        zap trash: [
            "~/Library/Application Support/PdfCraft",
            "~/Library/Caches/PdfCraft",
        ]
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/pdfcraft/releases/download/v0.23.1/pdfcraft-0.23.1-linux-aarch64.AppImage"
            sha256 "a3c579907ce0fae247d1073c2256e8874b1115d131ff5bb15c9c8f48e9866777"
            app_image "pdfcraft-0.23.1-linux-aarch64.AppImage", target: "PdfCraft.AppImage"
        else
            url "https://github.com/storytold/pdfcraft/releases/download/v0.23.1/pdfcraft-0.23.1-linux-x86_64.AppImage"
            sha256 "381dbb3e499b137d08707fa57aa62c95ef8ef53ca286a4a408cb07a0c09de233"
            app_image "pdfcraft-0.23.1-linux-x86_64.AppImage", target: "PdfCraft.AppImage"
        end
        zap trash: [
            "~/.config/pdfcraft",
            "~/.local/share/pdfcraft",
            "~/.cache/pdfcraft",
        ]
    end

    name "PdfCraft"
    desc "Acrobat-style PDF viewer and editor"
    homepage "https://github.com/storytold/pdfcraft"

    livecheck do
        url :url
        strategy :github_latest
    end
end
