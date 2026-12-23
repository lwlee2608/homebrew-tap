cask "marker" do
  arch arm: "aarch64", intel: "x64"

  version "1.2.1"
  sha256 arm:   "d3a1e7217e1a74ce885e8bc31e6acb02aec945baed198008a14d15c027a6ab35",
         intel: "37cd08fbde96c7108543ae730d371d02e297ad8adc8abddaf023d912ee8e592b"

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
