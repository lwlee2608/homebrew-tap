cask "marker" do
  arch arm: "aarch64", intel: "x64"

  version "1.2.2"
  sha256 arm:   "2cf357582bcbd9d915e111c7e347dbc0922a58e58dab20c740faffcfec9bd5ab",
         intel: "b572381d83896a7974bf38cdc26185718cef5416ffb7f77a7bfcdcd2353a1c1e"

  url "https://github.com/lwlee2608/marker/releases/download/v#{version}/marker_#{version}_#{arch}.dmg"
  name "Marker"
  desc "Minimal Markdown viewer"
  homepage "https://github.com/lwlee2608/marker"

  depends_on macos: :any

  app "marker.app"
  command_wrapper "marker", content: <<~SH
    #!/bin/sh
    app=#{Shellwords.escape("#{appdir}/marker.app")}
    case "$1" in
      --version|-V) exec "$app/Contents/MacOS/marker" "$1" ;;
    esac
    exec /usr/bin/open -a "$app" "$@"
  SH

  preflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/marker.app"]
  end
end
