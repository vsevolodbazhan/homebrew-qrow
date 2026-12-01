cask "qrow@nightly" do
  version "0.6.0-nightly.20261201.70"
  sha256 "77dd7217a1516acf02fc14749a222cd4e0971d9d08fc22dbe332112aad881aa8"

  url "https://github.com/vsevolodbazhan/qrow/releases/download/v#{version}/Qrow-#{version}.dmg"
  name "Qrow"
  desc "Desktop SQL client for Apache Kyuubi and Spark"
  homepage "https://github.com/vsevolodbazhan/qrow"

  depends_on :macos

  app "Qrow.app"
end
