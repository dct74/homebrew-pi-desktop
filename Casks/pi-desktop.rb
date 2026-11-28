cask "pi-desktop" do
  version "1.2.0"
  sha256 "68c3dda3efb710b5f709f51902d7b91d2c9953b41f4956644c4c4b22e53aca9d"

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
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/Pi Desktop.app"]
  end

  caveats <<~EOS
    Pi Desktop is a shell for the `pi` CLI and expects it on PATH:

      npm install -g @earendil-works/pi-coding-agent

    This is a community fork of gustavonline/pi-desktop. Sessions, extensions,
    skills and settings live in ~/.pi/agent and are shared with the terminal CLI.
  EOS
end
