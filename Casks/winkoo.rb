cask "winkoo" do
  arch arm: "aarch64", intel: "x64"

  version "1.1.6"
  sha256 arm: "b5d749820df8c53e8be94349b8753ee7d8389b12e2c2baa6280ce6c530c1d639",
         intel: "2954a72e22686e2e5a9e6f7484bf9c6f85ecfbb15ce779c756d697135bec8265"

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
