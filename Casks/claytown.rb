cask "claytown" do
  version "0.3.2"
  sha256 "f03a657c49927093b0567125c203c4b836df288dc72c753ee44895776c8ff6e9"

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
