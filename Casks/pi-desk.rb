cask "pi-desk" do
  version "0.9.6"
  sha256 "e9a1827ba820a9882b913df3170972e22996d4c00078ce7d86e8c7804d74a6f1"

  url "https://github.com/dct74/pi-desktop-swift/releases/download/v#{version}/Pi.Desk_#{version}_aarch64.dmg"
  name "Pi Desk"
  desc "Native SwiftUI front-end for the Pi coding agent CLI"
  homepage "https://github.com/dct74/pi-desktop-swift"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Pi Desk.app"

  postflight_steps do
    # Unsigned build: clear the quarantine flag so Gatekeeper lets it launch.
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/Pi Desk.app"]
  end

  caveats <<~EOS
    Pi Desk drives the `pi` CLI over `pi --mode rpc`. Install it first:

      npm install -g @earendil-works/pi-coding-agent

    Sessions, extensions and credentials live in ~/.pi/agent and are shared
    with the terminal CLI.
  EOS
end
