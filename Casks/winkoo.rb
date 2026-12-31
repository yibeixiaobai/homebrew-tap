cask "winkoo" do
  arch arm: "aarch64", intel: "x64"

  version "1.1.6"
  sha256 arm: "443ee9c75802d201472a0b0f89e729355e7285e3c6b96c1a57ffa695fa2731d8",
         intel: "ddeb89a96797bbaae827514eb90ca461893d6f4701058b7865ed52b337b1f28c"

  url "https://github.com/yibeixiaobai/winkoo-agent/releases/download/v#{version}/Winkoo_#{version}_#{arch}.dmg",
      verified: "github.com/yibeixiaobai/winkoo-agent/"
  name "Winkoo"
  desc "Winkoo Desktop Agent"
  homepage "https://github.com/yibeixiaobai/winkoo-agent"

  auto_updates true
  depends_on macos: ">= :ventura"

  app "Winkoo.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/Winkoo.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/ai.winkoo.desktop",
    "~/Library/Caches/ai.winkoo.desktop",
    "~/Library/WebKit/ai.winkoo.desktop",
  ]
end
