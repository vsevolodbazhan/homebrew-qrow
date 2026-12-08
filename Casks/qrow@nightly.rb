cask "qrow@nightly" do
  version "0.7.0-nightly.20261208.77"
  sha256 "2b23a47b46a136825ae5391156a0c1db632d8c0bee79e895a3ecda280eb2beef"

  url "https://github.com/vsevolodbazhan/qrow/releases/download/v#{version}/Qrow-#{version}.dmg"
  name "Qrow"
  desc "Desktop SQL client for Apache Kyuubi and Spark"
  homepage "https://github.com/vsevolodbazhan/qrow"

  depends_on :macos

  app "Qrow.app"
end
