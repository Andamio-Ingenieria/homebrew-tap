cask "warplan" do
  version "0.8.2"
  sha256 "e84eca101db3b50e7a8fa15de0bb5e6405e3141a08aa24beae6db028f931acc8"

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
