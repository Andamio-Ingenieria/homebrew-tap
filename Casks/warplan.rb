cask "warplan" do
  version "0.9.0"
  sha256 "70cc3fd3ec8464c9371630b018cf77e949feeddc1f672ba828f1da426645210b"

  url "https://github.com/Andamio-Ingenieria/warplan/releases/download/v#{version}/Warplan_#{version}_universal.dmg"
  name "Warplan"
  desc "Mapa de guerra táctico para gestionar servidores locales, puertos y URLs *.localhost"
  homepage "https://github.com/Andamio-Ingenieria/warplan"

  auto_updates true

  app "Warplan.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/Warplan.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/com.warplan.app",
    "~/Library/Application Support/com.warplan.Warplan",
    "~/Library/Caches/com.warplan.app",
    "~/Library/Preferences/com.warplan.app.plist",
  ]
end
