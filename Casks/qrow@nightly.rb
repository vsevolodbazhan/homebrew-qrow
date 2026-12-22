cask "qrow@nightly" do
  version "0.8.0-nightly.20261222.87"
  sha256 "3db387329639fd7cec533edec50f262e12f188b355ebbb6b7b0d2df969877f6a"

  url "https://github.com/vsevolodbazhan/qrow/releases/download/v#{version}/Qrow-#{version}.dmg"
  name "Qrow"
  desc "Desktop SQL client for Apache Kyuubi and Spark"
  homepage "https://github.com/vsevolodbazhan/qrow"

  depends_on :macos

  app "Qrow.app"
end
