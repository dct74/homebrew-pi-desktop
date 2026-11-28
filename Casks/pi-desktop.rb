cask "pi-desktop" do
  version "1.1.0"
  sha256 "724b2ae618a6c82d59620706443c36b7951395c7e0cf9645ed1966231a29ac3e"

  url "https://github.com/dct74/pi-desktop/releases/download/v#{version}/Pi.Desktop_#{version}_aarch64.dmg"
  name "Pi Desktop"
  desc "Desktop shell for the Pi coding agent CLI (community fork)"
  homepage "https://github.com/dct74/pi-desktop"

  depends_on arch: :arm64
  depends_on macos: :big_sur

  app "Pi Desktop.app"

  postflight_steps do
    # The build is not notarized, so Gatekeeper refuses to launch it until the
    # quarantine attribute is cleared.
    system_command "/usr/bin/xattr", args: ["-cr", "#{appdir}/Pi Desktop.app"]
  end

  caveats <<~EOS
    Pi Desktop is a shell for the `pi` CLI and expects it on PATH:

      npm install -g @earendil-works/pi-coding-agent

    This is a community fork of gustavonline/pi-desktop. Sessions, extensions,
    skills and settings live in ~/.pi/agent and are shared with the terminal CLI.
  EOS
end
