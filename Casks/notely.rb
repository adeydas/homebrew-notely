cask "notely" do
  version "9.45.0,202"
  sha256 "5e1506d48e7e6109fe2bbceb353b802f14f528c6fa83d204357e5cef5c95d463"

  url "https://notelyapp.ca/downloads/releases/#{version.csv.first}/#{version.csv.second}/Notely.dmg"
  name "Notely"
  desc "Notes, tasks, and AI chat in a private workspace"
  homepage "https://notelyapp.ca/"

  livecheck do
    url "https://notelyapp.ca/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :tahoe

  app "Notely.app"
end
