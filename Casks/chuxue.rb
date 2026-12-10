cask "chuxue" do
  version "2.1.2"
  sha256 "76cf9a1a6822f678cd71aa88fba37ab6e46e31e697c95167c9c7264ffc07409a"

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
