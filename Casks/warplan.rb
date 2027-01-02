cask "warplan" do
  version "0.9.2"
  sha256 "2bd9be3d41422cdfe9b26e52bc8da17553b27fedcdcc2cc8c2bacf6fd3408d04"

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
