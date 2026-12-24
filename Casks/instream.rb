# frozen_string_literal: true

cask "instream" do
  version "0.4.4"
  sha256 "775e46f13da1c0998ce91c700f0b015c059d692385409d91c6cab2867a409398"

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
