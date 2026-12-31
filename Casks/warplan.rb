cask "warplan" do
  version "0.9.1"
  sha256 "05717115d68ae22c4e66549478dee2828f6ab1ec11b5d6a6cd952ec5364e3058"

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
