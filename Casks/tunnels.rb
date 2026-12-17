cask "tunnels" do
  version "0.2.0"
  sha256 "969f533d8237471db73defec00b2c4c757f01c3b42db0804f0b814aa36c25860"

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
