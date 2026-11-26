cask "gifpaste" do
  version "0.1.0"
  # Replaced with the real checksum by the gifpaste release workflow.
  sha256 "33184942bfb64cd08331d56f2a50ca5780da403b2b6bb56ec1a49239ba6cfde6"

  url "https://github.com/isibeni/gifpaste/releases/download/v#{version}/GifPaste-#{version}.zip"
  name "GifPaste"
  desc "Menu bar GIPHY search that pastes the GIF at the cursor"
  homepage "https://github.com/isibeni/gifpaste"

  depends_on macos: ">= :monterey"

  app "GifPaste.app"

  postflight do
    # GifPaste is signed with a self-signed certificate and not notarized by Apple,
    # so Gatekeeper would block it. Remove the download quarantine flag.
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/GifPaste.app"]
  end

  uninstall quit: "io.github.isibeni.gifpaste"

  zap trash: "~/Library/Preferences/io.github.isibeni.gifpaste.plist"

  caveats <<~EOS
    GifPaste is not notarized by Apple; this cask removes the quarantine flag on install.
    Source: https://github.com/isibeni/gifpaste

    On first launch: enter your GIPHY API key and allow GifPaste under
    System Settings → Privacy & Security → Accessibility.
  EOS
end
