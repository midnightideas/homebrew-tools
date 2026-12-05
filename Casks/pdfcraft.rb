cask "pdfcraft" do
    version "0.23.2"

    on_macos do
        url "https://github.com/storytold/pdfcraft/releases/download/v0.23.2/pdfcraft-0.23.2-macos-universal.dmg"
        sha256 "26aefff5acf556411ba715586a4e299290466a6e45c9950c98b2806b977ac564"
        app "PdfCraft.app"
        zap trash: [
            "~/Library/Application Support/PdfCraft",
            "~/Library/Caches/PdfCraft",
        ]
    end

    on_linux do
        if Hardware::CPU.arm?
            url "https://github.com/storytold/pdfcraft/releases/download/v0.23.2/pdfcraft-0.23.2-linux-aarch64.AppImage"
            sha256 "65cd30ba0e635cbeffb3a212e2012aa53e76d6a35bc71bbddd7dfc134a45d1e6"
            app_image "pdfcraft-0.23.2-linux-aarch64.AppImage", target: "PdfCraft.AppImage"
        else
            url "https://github.com/storytold/pdfcraft/releases/download/v0.23.2/pdfcraft-0.23.2-linux-x86_64.AppImage"
            sha256 "8d92fda7d2f6d0c61cb753f025454197a5f4b6d0fe90fa6ce887fd2a0a7a5459"
            app_image "pdfcraft-0.23.2-linux-x86_64.AppImage", target: "PdfCraft.AppImage"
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
