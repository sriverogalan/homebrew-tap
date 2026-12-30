cask "zashot" do
  version "0.13.0"
  sha256 "4a5a23a74f829309f674b40f8c0c575fb6822bdb6505adde5434888e26fc8ac2"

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
