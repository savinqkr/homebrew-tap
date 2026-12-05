cask "claytown" do
  version "0.3.0"
  sha256 "2bbdc1fc22c503fdb330c988c5cd6f70333923ca44e6010e8b215d29160b9c46"

  url "https://github.com/savinqkr/claytown-releases/releases/download/v#{version}/Claytown-#{version}-arm64-mac.zip"
  name "Claytown"
  desc "Clay village where Claude Code agents work"
  homepage "https://github.com/savinqkr/claytown-releases"

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Claytown.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Claytown.app"]
  end

  zap trash: "~/Library/Application Support/Claytown"
end
