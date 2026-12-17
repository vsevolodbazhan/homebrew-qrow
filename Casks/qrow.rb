cask "qrow" do
  version "0.7.0"
  sha256 "1dc96a1f59a2099f96f1c3c3192239a5127d32cb39badeefb898f68553774c0d"

  url "https://github.com/vsevolodbazhan/qrow/releases/download/v#{version}/Qrow-#{version}.dmg"
  name "Qrow"
  desc "Desktop SQL client for Apache Kyuubi and Spark"
  homepage "https://github.com/vsevolodbazhan/qrow"

  depends_on :macos

  app "Qrow.app"
end
