cask "qrow" do
  version "0.6.0"
  sha256 "5212a951b0f7572c44530b1d3840624d7067164773f9b619b587d3653dc8870c"

  url "https://github.com/vsevolodbazhan/qrow/releases/download/v#{version}/Qrow-#{version}.dmg"
  name "Qrow"
  desc "Desktop SQL client for Apache Kyuubi and Spark"
  homepage "https://github.com/vsevolodbazhan/qrow"

  depends_on :macos

  app "Qrow.app"
end
