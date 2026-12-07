cask "chuxue" do
  version "2.0.1"
  sha256 "6656344b97b24f137c5f884d756d8123a4708d79bb7fda3b080759ccfccacc1e"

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
