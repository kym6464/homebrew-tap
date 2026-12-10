cask "space-browser" do
  version "1.0.0"
  sha256 "e34932e2d9fce7999ffb66268d104319a2dc97d47ac7b1a3e34410158cb513de"

  url "https://github.com/kym6464/space-browser/releases/download/v#{version}/SpaceBrowser-#{version}.zip"
  name "SpaceBrowser"
  desc "Space-aware macOS default browser router for Chrome with temporary profile switching"
  homepage "https://github.com/kym6464/space-browser"

  depends_on macos: ">= :ventura"

  app "SpaceBrowser.app"
  binary "space-browser"

  postflight do
    lsregister = "/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Support/lsregister"
    system_command lsregister, args: ["-f", "#{appdir}/SpaceBrowser.app"] if File.exist?(lsregister)
  end

  zap trash: "~/.config/space-browser"

  caveats <<~EOS
    SpaceBrowser is ad-hoc signed. If macOS blocks it on first launch, install with --no-quarantine or run:
      xattr -dr com.apple.quarantine #{appdir}/SpaceBrowser.app

    Next steps:
      1. Set your default Chrome profile:
           space-browser profiles
           space-browser default <name|email>
      2. Select SpaceBrowser in:
           System Settings -> Desktop & Dock -> Default web browser
  EOS
end
