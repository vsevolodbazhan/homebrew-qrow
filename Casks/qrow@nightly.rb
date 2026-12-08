cask "qrow@nightly" do
  version "0.7.0-nightly.20261207.75"
  sha256 "6e54a488a528e41ce480553b2776a9337b1776eeab79574fbd43e31733bbe904"

  url "https://github.com/vsevolodbazhan/qrow/releases/download/v#{version}/Qrow-#{version}.dmg"
  name "Qrow"
  desc "Desktop SQL client for Apache Kyuubi and Spark"
  homepage "https://github.com/vsevolodbazhan/qrow"

  depends_on :macos

  app "Qrow.app"
end
