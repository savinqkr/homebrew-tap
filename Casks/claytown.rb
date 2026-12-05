cask "claytown" do
  version "0.4.0"
  sha256 "7e7e4d41a256d8987e3ac416d718e1f06bc8d68486c5612348f120b7880d286c"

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
