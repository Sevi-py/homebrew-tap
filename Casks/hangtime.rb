cask "hangtime" do
  version "1.0.5"
  sha256 "06f7b8cf977189831f295855bb8e9bc3ee0cdb2907fb45634e02caad583f4cf5"

  url "https://github.com/Sevi-py/hangtime/releases/download/v#{version}/Hangtime-#{version}.zip"
  name "Hangtime"
  desc "Menu bar app and widgets showing what's left of your AI coding subscriptions"
  homepage "https://github.com/Sevi-py/hangtime"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :tahoe

  app "Hangtime.app"

  # Make placed widgets load the new extension after an install or `brew upgrade`.
  postflight_steps do
    run "/usr/bin/pluginkit",
        args:         ["-a", "{{appdir}}/Hangtime.app/Contents/PlugIns/HangtimeWidgets.appex"],
        must_succeed: false
    run "/usr/bin/killall", args: ["chronod"], must_succeed: false
  end

  # No `uninstall quit:`/`login_item:` on purpose: `brew upgrade` runs them, which would quit Hangtime while it
  # is the one running the upgrade and drop the user's Open at Login choice. Hangtime restarts itself instead.

  zap trash: [
    "~/Library/Application Support/Hangtime",
    "~/Library/Caches/app.hangtime.mac",
    "~/Library/Containers/app.hangtime.mac.widgets",
    "~/Library/Group Containers/8XX544GLPH.app.hangtime.shared",
    "~/Library/HTTPStorages/app.hangtime.mac",
    "~/Library/Preferences/app.hangtime.mac.plist",
  ]
end
