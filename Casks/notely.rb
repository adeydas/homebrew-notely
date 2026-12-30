cask "notely" do
  version "9.41.0,198"
  sha256 "c0c2890f5b3186b78e39d241296c14899130b9f1ee163cb1d379372bcb8cce98"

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
