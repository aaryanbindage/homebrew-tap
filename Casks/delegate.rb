cask "delegate" do
  version "0.3.1"
  sha256 "742976c38e65249802dd5ddcb07e3416ff37d207fb810e9e3d07dfd2a3c19c97"

  url "https://github.com/aaryanbindage/delegate/releases/download/v#{version}/Delegate-#{version}-macos-arm64.dmg",
      verified: "github.com/aaryanbindage/delegate/"
  name "Delegate"
  desc "Run tests and builds on your most powerful machine from any device"
  homepage "https://aaryanbindage.github.io/delegate/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :big_sur

  app "Delegate.app"
  binary "#{appdir}/Delegate.app/Contents/MacOS/Delegate", target: "delegate"

  uninstall launchctl: "com.delegate.server"

  zap trash: "~/.delegate"

  caveats <<~EOS
    Delegate is not signed or notarized yet. If macOS blocks the first launch,
    right-click the app and choose Open, or run:
      xattr -dr com.apple.quarantine /Applications/Delegate.app
  EOS
end
