cask "portside" do
  version "0.5.0"
  sha256 "7aa258e56d7e2ef2f64e3c5b7ddbff120a8e69c7d9aa268893c97740cd94de19"

  url "https://github.com/sbtrct/portside/releases/download/v#{version}/Portside-#{version}.dmg"
  name "Portside"
  desc "Menu bar app for local dev servers"
  homepage "https://github.com/sbtrct/portside"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Portside.app"

  # Without this, `brew upgrade` replaces the bundle underneath a running
  # Portside, which keeps serving the old version until the user notices.
  uninstall quit: "design.subtract.portside"

  zap trash: [
    "~/Library/Application Support/Portside",
  ]
end
