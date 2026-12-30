cask "personos" do
  version "0.2.0-preview.4"
  sha256 "53562313d076b2e120010c5ada032778b56ab7936905c196a76cc6435218dedd"

  url "https://github.com/2049lab/PersonOS/releases/download/v#{version}/PersonOS-#{version}-arm64.dmg"
  name "PersonOS"
  desc "Local timeline for notes, web clips, recordings and AI conversations"
  homepage "https://github.com/2049lab/PersonOS"

  livecheck do
    url :url
    regex(/^v?(\d+\.\d+\.\d+(?:-(?:preview|beta|rc)\.\d+)?)$/i)
    strategy :github_releases do |json, regex|
      json.filter_map do |release|
        next if release["draft"]

        version = release["tag_name"]&.match(regex)&.[](1)
        next unless version && release["assets"]&.any? { |asset| asset["name"] == "PersonOS-#{version}-arm64.dmg" }

        version
      end
    end
  end

  depends_on macos: ">= :tahoe"
  depends_on arch: :arm64

  app "PersonOS.app"

  caveats <<~EOS
    Set up Touch ID before opening PersonOS. The Mac interface is in Simplified Chinese.
    Back up your library before upgrading from another preview or a development build.
    Chrome extension and setup instructions:
      https://github.com/2049lab/PersonOS/releases/tag/v#{version}
  EOS
end
