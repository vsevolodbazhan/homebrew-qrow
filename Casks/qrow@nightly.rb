cask "qrow@nightly" do
  version "0.8.0-nightly.20261231.90"
  sha256 "bba58b5efe2b0b9191f276056d6b57a9382740129508d1fc6e6b98a8572e6020"

  url "https://github.com/vsevolodbazhan/qrow/releases/download/v#{version}/Qrow-#{version}.dmg"
  name "Qrow"
  desc "Desktop SQL client for Apache Kyuubi and Spark"
  homepage "https://github.com/vsevolodbazhan/qrow"

  depends_on :macos

  app "Qrow.app"
end
