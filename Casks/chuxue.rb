cask "chuxue" do
  version "1.0.0"
  sha256 "d91577d6365f0b77675cc50f857d58a17e43a76120dfa2ba335823e703aaa860"

  url "https://github.com/billpwchan/chuxue/releases/download/v#{version}/Chuxue-#{version}.dmg"
  name "Chuxue"
  name "初雪"
  desc "Snow that settles on the Dock and your windows, with snowmen who throw back"
  homepage "https://github.com/billpwchan/chuxue"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "Chuxue.app"

  # Open source and ad-hoc signed, not notarised: clear the download quarantine so it opens.
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Chuxue.app"]
  end

  uninstall quit: "art.billpwchan.chuxue"

  zap trash: "~/Library/Preferences/art.billpwchan.chuxue.plist"
end
