cask "chuxue" do
  version "2.1.0"
  sha256 "7d7945a5712b42bd515eb239b64b791fcb674fd276b1a3e6fb512750ce3f03e5"

  url "https://github.com/billpwchan/chuxue/releases/download/v#{version}/Chuxue-#{version}.dmg"
  name "Chuxue"
  name "初雪"
  desc "Seasons and festivals on the desktop, with someone living on the Dock"
  homepage "https://github.com/billpwchan/chuxue"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Chuxue.app"

  # Open source and ad-hoc signed, not notarised: clear the download quarantine so it opens.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Chuxue.app"]
  end

  uninstall quit: "art.billpwchan.chuxue"

  zap trash: "~/Library/Preferences/art.billpwchan.chuxue.plist"
end
