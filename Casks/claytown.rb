cask "claytown" do
  version "0.2.0"
  sha256 "e170d4f77596aa1c4d01d56ba0e43348f311f911fb0d8014d8c2f7f08a0f9dce"

  url "https://github.com/savinqkr/claytown-releases/releases/download/v#{version}/Claytown-#{version}-arm64-mac.zip"
  name "Claytown"
  desc "Clay village where Claude Code agents work"
  homepage "https://github.com/savinqkr/claytown-releases"

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Claytown.app"

  # Not signed with a paid Apple Developer ID: without this macOS refuses to open the app.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Claytown.app"]
  end

  zap trash: "~/Library/Application Support/Claytown"
end
