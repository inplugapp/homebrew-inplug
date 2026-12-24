# frozen_string_literal: true

cask "instream" do
  version "0.4.2"
  sha256 "53a222793b970086c7c8db39a46486276a2aaaa5fdc041523578afc5413437b4"

  url "https://github.com/inplugapp/InStream-releases/releases/download/v#{version}/InStream.zip",
      verified: "github.com/inplugapp/InStream-releases/"
  name "InStream"
  desc "Plug-in that lets people hear your mix live on their phone"
  homepage "https://inplug.app/instream/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  audio_unit_plugin "InStream.component"
  vst3_plugin "InStream.vst3"

  zap trash: "~/Library/Application Support/InStream"

  caveats <<~EOS
    Reopen your DAW, then put InStream last on your master.
  EOS
end
