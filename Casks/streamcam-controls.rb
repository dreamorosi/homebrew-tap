cask "streamcam-controls" do
  version "1.0.0"
  sha256 "97437134e792e20a45fa0f09cd1570abe42ad51ee9fc4cdc9ba7eea7b7cd3c9c"

  url "https://github.com/dreamorosi/streamcam-controls/releases/download/v#{version}/StreamCam-Controls-#{version}-arm64.dmg"
  name "StreamCam Controls"
  desc "Native preview and controls for Logitech StreamCam"
  homepage "https://github.com/dreamorosi/streamcam-controls"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "StreamCam Controls.app"
  binary "#{appdir}/StreamCam Controls.app/Contents/MacOS/streamcam"

  uninstall quit: "com.dreamorosi.streamcam-controls"

  caveats <<~EOS
    This app is ad-hoc signed, not notarized. macOS may require explicit
    Open Anyway approval in System Settings > Privacy & Security.
    Launch the app and allow Camera access before using its preview.
  EOS
end
