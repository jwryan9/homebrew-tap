cask "jetty-pro" do
  version "1.1.4"
  sha256 "bb5402f9db96e4ebffcbd9def169de835808d617206184f10f50ae8489a2ca2c"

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
