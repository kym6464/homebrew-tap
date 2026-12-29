cask "space-browser" do
  version "1.4.0"
  sha256 "df7d2c921099e1dbc4ef4b5f36ecb4fb732df9cc6d60999429345714b58d3f0c"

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
