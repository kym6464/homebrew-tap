cask "space-browser" do
  version "1.3.0"
  sha256 "9668d70d84a225e2d15d7f5005e72a02e384010f1ad07b1f89f1e10bb8ced455"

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
