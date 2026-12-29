"""Writes Casks/zashot.rb for a release. The release says what its app is called: up to 0.12
it is Better Screenshoot, and a release that does not say it is one of those."""

import os
import re

version = os.environ["VERSION"]
sha256 = os.environ["SHA256_ARM"]
app = os.environ.get("APP") or "Better Screenshoot"
if not re.fullmatch(r"[0-9][0-9A-Za-z.+-]*", version) or not re.fullmatch(r"[0-9a-f]{64}", sha256):
    raise SystemExit("The version or the checksum is not valid")
if app not in ("Zashot", "Better Screenshoot"):
    raise SystemExit(f"Unknown app name: {app}")

repo = "https://github.com/sriverogalan/better-screenshoot"
dmg = app.replace(" ", ".")
with open("Casks/zashot.rb", "w") as cask:
    cask.write(f"""cask "zashot" do
  version "{version}"
  sha256 "{sha256}"

  url "{repo}/releases/download/v#{{version}}/{dmg}_#{{version}}_aarch64.dmg"
  name "Zashot"
  desc "Screenshot tool with a built-in editor"
  homepage "{repo}"

  depends_on arch: :arm64

  app "{app}.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{{{appdir}}}}/{app}.app"]
  end
end
""")
print(f"Updated cask to {version} ({app}, sha256: {sha256})")
