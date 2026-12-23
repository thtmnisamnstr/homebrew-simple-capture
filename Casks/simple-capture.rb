cask "simple-capture" do
  version "0.1.1"
  sha256 "79400a58773117f4d359446c3ef0b5a0f944c10519865331fd4c746c5ac3e45a"

  url "https://github.com/thtmnisamnstr/simple-capture/releases/download/v#{version}/simple-capture_#{version}_aarch64.dmg"
  name "simple-capture"
  desc "Screen recorder and video editor"
  homepage "https://github.com/thtmnisamnstr/simple-capture"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "simple-capture.app"

  uninstall quit: "com.simplecapture.desktop"

  zap trash: [
    "~/Library/Application Support/com.simplecapture.desktop",
    "~/Library/Caches/com.simplecapture.desktop",
    "~/Library/Containers/com.simplecapture.desktop",
    "~/Library/WebKit/com.simplecapture.desktop",
  ]
end
