cask "qrow@nightly" do
  version "0.7.0-nightly.20261214.80"
  sha256 "bb9de79779078e8a74934a7ecf730875765a7abd0eb3cdbceac10a4b763e61d3"

  url "https://github.com/vsevolodbazhan/qrow/releases/download/v#{version}/Qrow-#{version}.dmg"
  name "Qrow"
  desc "Desktop SQL client for Apache Kyuubi and Spark"
  homepage "https://github.com/vsevolodbazhan/qrow"

  depends_on :macos

  app "Qrow.app"
end
