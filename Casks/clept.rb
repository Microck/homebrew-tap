cask "clept" do
  version "0.1.1"
  sha256 "9159635258c0535e37b0fde15625168a49779ac00b0221fc16938fb2cc79572d"

  url "https://github.com/Microck/clept/releases/download/v#{version}/clept-#{version}-macos-arm64.dmg"
  name "Clept"
  desc "Small, fast clipboard history that stays encrypted on your computer"
  homepage "https://clept.micr.dev"

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Clept.app"

  zap trash: [
    "~/Library/Application Support/Clept",
    "~/Library/Input Methods/Clept Text Cursor.app",
  ]
end
