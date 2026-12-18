cask "pipz" do
  version "1.5.1"
  sha256 "9b009cf7c8d874f69afea07e685411c66001874a8c1e0e5c72082d38e0e377d8"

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
