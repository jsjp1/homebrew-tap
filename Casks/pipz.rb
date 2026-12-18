cask "pipz" do
  version "1.5.1"
  sha256 "e6b09e911838d1ec21c10d984cb37a7fe836d099a1e741f44da484575b94fa04"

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
