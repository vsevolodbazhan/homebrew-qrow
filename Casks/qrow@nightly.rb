cask "qrow@nightly" do
  version "0.7.0-nightly.20261209.78"
  sha256 "631993654db4024dcef00349c73c39893b299e7db59af86daf482f0496704ab5"

  url "https://github.com/vsevolodbazhan/qrow/releases/download/v#{version}/Qrow-#{version}.dmg"
  name "Qrow"
  desc "Desktop SQL client for Apache Kyuubi and Spark"
  homepage "https://github.com/vsevolodbazhan/qrow"

  depends_on :macos

  app "Qrow.app"
end
