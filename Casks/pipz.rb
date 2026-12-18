cask "pipz" do
  version "1.5.1"
  sha256 "d93731255c4c1205d1c13ebebf12860b85c8331353c3737c5520ddd42b7d5569"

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
