# frozen_string_literal: true

cask "instream" do
  version "0.4.1"
  sha256 "cd22d6f936dc2fb8e84cf7406dc925b936c93b39b3ef2340197396fed0007de2"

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
