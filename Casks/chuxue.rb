cask "chuxue" do
  version "2.1.3"
  sha256 "b80024405a93ff912f2e93ab5404e82fd2525ba4f0d3edf466a1dbc8e6b04572"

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
