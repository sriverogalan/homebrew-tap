cask "zashot" do
  version "0.13.2"
  sha256 "5481de6fc240b9ab6109cdf0b22a2092943de21f1961a4ab853b670320cef6d3"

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
