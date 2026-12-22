cask "qrow@nightly" do
  version "0.8.0-nightly.20261222.88"
  sha256 "ed28208c12611c383edf9a7a5e66fa4e1c1053bee4e0ee16de783d704140aaba"

  url "https://github.com/vsevolodbazhan/qrow/releases/download/v#{version}/Qrow-#{version}.dmg"
  name "Qrow"
  desc "Desktop SQL client for Apache Kyuubi and Spark"
  homepage "https://github.com/vsevolodbazhan/qrow"

  depends_on :macos

  app "Qrow.app"
end
