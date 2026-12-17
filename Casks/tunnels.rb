cask "tunnels" do
  version "0.1.2"
  sha256 "b816ab57e4c2441042b60c38abedf92b2b926f4161a9af93fac8b6967962c139"

  url "https://github.com/MohammedEsafi/tunnels/releases/download/v#{version}/Tunnels-v#{version}.zip"
  name "Tunnels"
  desc "Menu bar app for ssh port forwards"
  homepage "https://github.com/MohammedEsafi/tunnels"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Tunnels.app"

  # The build is signed ad hoc, so Gatekeeper refuses it while the download's
  # quarantine flag is set. Remove this block once releases are notarized.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Tunnels.app"]
  end

  uninstall quit: "com.mohammedesafi.tunnels"

  zap trash: [
    "~/.config/tunnels",
    "~/Library/Application Support/Tunnels",
  ]
end
