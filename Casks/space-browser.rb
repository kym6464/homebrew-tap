cask "space-browser" do
  version "1.2.0"
  sha256 "9903a1de7bd8b6c96b5bbe92c12555ca57c27ccfde194166a10a8b7685b415e1"

  url "https://github.com/kym6464/space-browser/releases/download/v#{version}/SpaceBrowser-#{version}.zip"
  name "SpaceBrowser"
  desc "Space-aware macOS default browser router for Chrome with temporary profile switching"
  homepage "https://github.com/kym6464/space-browser"

  depends_on macos: :ventura

  app "SpaceBrowser.app"
  binary "space-browser"

  zap trash: "~/.config/space-browser"

  caveats <<~EOS
    SpaceBrowser is ad-hoc signed. Clear the quarantine flag once before first launch:
      xattr -dr com.apple.quarantine #{appdir}/SpaceBrowser.app

    Next steps:
      1. Set your default Chrome profile:
           space-browser profiles
           space-browser default <name|email>
      2. Select SpaceBrowser in:
           \e]8;;x-apple.systempreferences:com.apple.Desktop-Settings.extension\e\\System Settings -> Desktop & Dock -> Default web browser\e]8;;\e\\
  EOS
end
