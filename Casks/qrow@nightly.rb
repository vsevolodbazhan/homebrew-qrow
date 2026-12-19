cask "qrow@nightly" do
  version "0.8.0-nightly.20261219.85"
  sha256 "d3cad79c485d7c6708ff44508592e21e097a19a680a0ee0de3645ea43e99fea7"

  url "https://github.com/vsevolodbazhan/qrow/releases/download/v#{version}/Qrow-#{version}.dmg"
  name "Qrow"
  desc "Desktop SQL client for Apache Kyuubi and Spark"
  homepage "https://github.com/vsevolodbazhan/qrow"

  depends_on :macos

  app "Qrow.app"
end
