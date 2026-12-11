cask "notely" do
  version "9.7.1,164"
  sha256 "eeb2b2e23e1c503e081feef571b6616f4ea8e7594d0c1fa07fbd0fc3c9c2b5e5"

  url "https://notelyapp.ca/downloads/releases/#{version.csv.first}/#{version.csv.second}/Notely.dmg"
  name "Notely"
  desc "Notes, tasks, and AI chat in a private workspace"
  homepage "https://notelyapp.ca/"

  livecheck do
    url "https://notelyapp.ca/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Notely.app"
end
