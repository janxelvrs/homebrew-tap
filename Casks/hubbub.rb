# typed: strict
# frozen_string_literal: true

cask "hubbub" do
  version "0.8.0"
  sha256 "a8c6c9281f8992760915a628139331d0bc919c726328779513b638f4619c718f"

  url "https://github.com/janxelvrs/hubbub/releases/download/v#{version}/Hubbub-#{version}.dmg"
  name "Hubbub"
  desc "Private dictation that runs entirely on your device"
  homepage "https://github.com/janxelvrs/hubbub"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Hubbub.app"

  uninstall quit: "de.elvision-studios.hubbub"

  # The speech model is shared with other apps that use FluidAudio, so it stays.
  zap trash: [
    "~/Library/Application Support/Hubbub",
    "~/Library/Preferences/de.elvision-studios.hubbub.plist",
  ]
end
