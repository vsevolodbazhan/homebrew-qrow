cask "qrow@nightly" do
  version "0.6.0-nightly.20261130.69"
  sha256 "7dc7fc67fcd5e42ab714ab3abd4eefa834e3ab5c1926602d47f552a66a6b763e"

  url "https://github.com/vsevolodbazhan/qrow/releases/download/v#{version}/Qrow-#{version}.dmg"
  name "Qrow"
  desc "Desktop SQL client for Apache Kyuubi and Spark"
  homepage "https://github.com/vsevolodbazhan/qrow"

  depends_on :macos

  app "Qrow.app"
end
