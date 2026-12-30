cask "zashot" do
  version "0.13.1"
  sha256 "e23b92ee7a820adf53010a1c93fcfba56dca48d34134bc345273e16503e1f9f7"

  url "https://github.com/sriverogalan/zashot/releases/download/v#{version}/Zashot_#{version}_aarch64.dmg"
  name "Zashot"
  desc "Screenshot tool with a built-in editor"
  homepage "https://github.com/sriverogalan/zashot"

  depends_on arch: :arm64

  app "Zashot.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/Zashot.app"]
  end
end
