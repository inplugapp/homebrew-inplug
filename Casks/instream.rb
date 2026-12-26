# frozen_string_literal: true

cask "instream" do
  version "0.5.1"
  sha256 "639329d22f0d0726dbe8ed6400a4b384ca5ff977b0a0e34b3850e9c989255d64"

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
  depends_on macos: :ventura

  audio_unit_plugin "InStream.component"
  vst3_plugin "InStream.vst3"

  zap trash: "~/Library/Application Support/InStream"

  caveats <<~EOS
    Reopen your DAW, then put InStream last on your master.
  EOS
end
