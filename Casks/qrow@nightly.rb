cask "qrow@nightly" do
  version "0.8.0-nightly.20261220.86"
  sha256 "5ed7d9208fe396de64c74437cf8d09d2555e309249b64a8654e1d53bfdade3d4"

  url "https://github.com/vsevolodbazhan/qrow/releases/download/v#{version}/Qrow-#{version}.dmg"
  name "Qrow"
  desc "Desktop SQL client for Apache Kyuubi and Spark"
  homepage "https://github.com/vsevolodbazhan/qrow"

  depends_on :macos

  app "Qrow.app"
end
