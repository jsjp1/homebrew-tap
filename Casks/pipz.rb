cask "pipz" do
  version "1.5.1"
  sha256 "2276b00552854f97ff0505b80b2b8cc4bf871f23895d10bd8339cad68b5218b8"

  url "https://getpipz.com/downloads/apple-silicon/Pipz.dmg?v=#{version}"
  name "PipZ"
  desc "Multi Picture-in-Picture floating windows for macOS"
  homepage "https://getpipz.com/"

  auto_updates true
  depends_on macos: :ventura

  app "Pipz.app"

  zap trash: [
    "~/Library/Application Support/Pipz",
    "~/Library/Preferences/com.jin.pipz.plist",
    "~/Library/Caches/com.jin.pipz",
  ]
end
