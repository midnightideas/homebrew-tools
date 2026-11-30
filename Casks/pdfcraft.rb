cask "pdfcraft" do
    version "0.23.0"

    on_macos do
        url "https://github.com/storytold/pdfcraft/releases/download/v0.23.0/pdfcraft-0.23.0-macos-universal.dmg"
        sha256 "e84c017796a4cfd48b4a6392ce20fe18742b8ccb9789c73cabf56d50d4fcab9e"
        app "PdfCraft.app"
        zap trash: [
            "~/Library/Application Support/PdfCraft",
            "~/Library/Caches/PdfCraft",
        ]
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/pdfcraft/releases/download/v0.23.0/pdfcraft-0.23.0-linux-aarch64.AppImage"
            sha256 "f6d431330c56c5e9f796810a0ee78fee4fc30b13256aeb41eea6fd57ecd13816"
            app_image "pdfcraft-0.23.0-linux-aarch64.AppImage", target: "PdfCraft.AppImage"
        else
            url "https://github.com/storytold/pdfcraft/releases/download/v0.23.0/pdfcraft-0.23.0-linux-x86_64.AppImage"
            sha256 "c5d3474aa214213c480deab0f611670789317b22dc308c1778037455fa68dfaa"
            app_image "pdfcraft-0.23.0-linux-x86_64.AppImage", target: "PdfCraft.AppImage"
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
