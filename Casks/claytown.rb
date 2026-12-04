cask "claytown" do
  version "0.2.2"
  sha256 "5e999e77ac90abecbb434a8b014435143e9793e39e7e6f58c36a19a1c2831ec5"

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
