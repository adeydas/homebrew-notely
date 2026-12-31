cask "notely" do
  version "9.43.0,200"
  sha256 "47d956181d24e1804aa03acd3eff9f098474a43fa990bf01ea5f72b2339fccd3"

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
