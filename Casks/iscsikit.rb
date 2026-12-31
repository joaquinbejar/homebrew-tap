cask "iscsikit" do
  version "1.2.0"
  sha256 "d2f305234eea105786a2e6bfef4d4c43fd95c48831334f619f7af9af1b76215f"

  url "https://github.com/joaquinbejar/iSCSIKit/releases/download/v#{version}/iSCSIKit-#{version}.dmg"
  name "iSCSIKit"
  desc "Connects iSCSI LUNs as disks, without a kernel extension"
  homepage "https://github.com/joaquinbejar/iSCSIKit"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "iSCSIKit.app"
  binary "#{appdir}/iSCSIKit.app/Contents/Library/iSCSIKitDaemon.app/Contents/MacOS/iSCSIKitDaemon",
         target: "iscsikitd"

  # The disks are disconnected before the app goes. If one is in use, nothing is removed.
  uninstall early_script: {
              executable:   "/bin/sh",
              args:         [
                "-c",
                '"$0" status >/dev/null 2>&1 || exit 0; "$0" stop || exit 1; ' \
                'for _ in $(seq 180); do "$0" status >/dev/null 2>&1 || exit 0; sleep 1; done; exit 1',
                "#{appdir}/iSCSIKit.app/Contents/Library/iSCSIKitDaemon.app/Contents/MacOS/iSCSIKitDaemon",
              ],
              must_succeed: true,
            },
            quit:         "com.taunais.iscsi-initiator"

  zap trash: [
    "~/Library/Application Support/iSCSIKit",
    "~/Library/Logs/iSCSIKit",
    "~/Library/Preferences/com.taunais.iscsi-initiator.plist",
  ]

  caveats <<~EOS
    Open iSCSIKit and install its driver. macOS asks you to allow it in System Settings.
    Before you uninstall, choose Remove Driver in the settings of the app.
  EOS
end
