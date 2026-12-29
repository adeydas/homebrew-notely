cask "notely" do
  version "9.39.0,196"
  sha256 "8e502099ff706f64006cbf7cbadffe0a2deb0c2e63c89f9082361676dab9c2e0"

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
