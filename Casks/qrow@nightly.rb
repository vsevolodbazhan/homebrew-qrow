cask "qrow@nightly" do
  version "0.8.0-nightly.20261219.84"
  sha256 "5f6e89ef313beb2d1f7cb1cac90d42427c7c042f10f4981699e3401efb9b9916"

  url "https://github.com/vsevolodbazhan/qrow/releases/download/v#{version}/Qrow-#{version}.dmg"
  name "Qrow"
  desc "Desktop SQL client for Apache Kyuubi and Spark"
  homepage "https://github.com/vsevolodbazhan/qrow"

  depends_on :macos

  app "Qrow.app"
end
