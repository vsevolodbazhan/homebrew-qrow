cask "qrow" do
  version "0.8.0"
  sha256 "61af7f93213a23a60ec428db7ba8df5408b93b6df1cec381715dc694194898f9"

  url "https://github.com/vsevolodbazhan/qrow/releases/download/v#{version}/Qrow-#{version}.dmg"
  name "Qrow"
  desc "Desktop SQL client for Apache Kyuubi and Spark"
  homepage "https://github.com/vsevolodbazhan/qrow"

  depends_on :macos

  app "Qrow.app"
end
