cask "jetty-pro" do
  version "1.0.9"
  sha256 "9de16e004dc69934515fc47ae414bccd7cffbd3e93bb69663607c51e0c6d1903"

  url "https://hypercritical.co/jetty-pro/downloads/Jetty%20Pro.zip"
  name "Jetty Pro"
  desc "Customizable Dock-like floating palettes for files, folders and apps"
  homepage "https://hypercritical.co/jetty-pro/"

  livecheck do
    url "https://hypercritical.co/jetty-pro/updates/appcast.xml"
    strategy :sparkle do |items|
      items.reject(&:channel).map(&:short_version).first
    end
  end

  auto_updates true
  depends_on macos: :tahoe

  app "Jetty Pro.app"

  zap trash: [
    "~/Library/Application Support/co.hypercritical.JettyPro",
    "~/Library/Caches/co.hypercritical.JettyPro",
    "~/Library/Preferences/co.hypercritical.JettyPro.plist",
  ]
end
