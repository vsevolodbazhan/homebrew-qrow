cask "qrow" do
  version "0.7.1"
  sha256 "dcfe3e40b7f78e1b464f87aad22ce3cd5ad2e22b33ecb6803f4fffba14d18908"

  url "https://github.com/vsevolodbazhan/qrow/releases/download/v#{version}/Qrow-#{version}.dmg"
  name "Qrow"
  desc "Desktop SQL client for Apache Kyuubi and Spark"
  homepage "https://github.com/vsevolodbazhan/qrow"

  depends_on :macos

  app "Qrow.app"
end
