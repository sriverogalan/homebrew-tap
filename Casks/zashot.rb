cask "zashot" do
  version "0.12.0"
  sha256 "5f2fcca657fac5dc251ff8548e6256f468428ffa76420b3c2835834c6180fb7a"

  url "https://github.com/sriverogalan/better-screenshoot/releases/download/v#{version}/Better.Screenshoot_#{version}_aarch64.dmg"
  name "Zashot"
  desc "Screenshot tool with a built-in editor"
  homepage "https://github.com/sriverogalan/better-screenshoot"

  depends_on arch: :arm64

  app "Better Screenshoot.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/Better Screenshoot.app"]
  end
end
