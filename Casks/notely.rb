cask "notely" do
  version "9.36.0,193"
  sha256 "5039979b1c1599331cc049011f9731f472826f896ddf4feb5a07bb4d2abab37d"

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
