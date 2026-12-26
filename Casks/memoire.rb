cask "memoire" do
  arch arm: "aarch64", intel: "x64"

  version "0.4.1"
  sha256 arm:   "bb08f758ba0dd6fbdcec631c62df06cea110d6c333079974d785758403b0447f",
         intel: "8d121ecdbb1cda928e98848e81050bb4531b8003d39959ef541f92a6fb65742c"

  url "https://github.com/Riley1101/memoire/releases/download/app-v#{version}/memoire_#{version}_#{arch}.dmg"
  name "Memoire"
  desc "Writing app for long-form fiction"
  homepage "https://memoirewriter.app/"

  livecheck do
    url :url
    regex(/^app-v(\d+(?:\.\d+)+)$/i)
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "memoire.app"

  caveats <<~EOS
    Memoire isn't notarized yet, so macOS blocks it the first time. Open it once,
    then choose System Settings > Privacy & Security > Open Anyway.
  EOS
end
