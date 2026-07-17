cask "pokemon-srm-editor" do
  version "0.1.2"
  sha256 "77c71b9904bf86ea9d2ec5efd9d4058fa68289fa59ab66e986170ca26f1b4cae"

  url "https://github.com/kasbuunk/pokemon/releases/download/v#{version}/Pokemon-SRM-Editor-macos-universal.zip"
  name "Pokémon SRM Editor"
  desc "Save editor for Pokémon Red/Blue/Yellow (Gen 1, .srm/.sav files)"
  homepage "https://github.com/kasbuunk/pokemon"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Pokémon SRM Editor.app"

  zap trash: [
    "~/Library/Application Support/pksave",
    "~/Library/Saved Application State/com.kasbuunk.pksave.savedState",
  ]

  caveats <<~EOS
    Pokémon SRM Editor is open source and built by a public GitHub Actions
    run, but it is ad-hoc signed rather than notarized by Apple. Install with

      brew install --cask --no-quarantine kasbuunk/tap/pokemon-srm-editor

    to skip the Gatekeeper prompt. If it is already installed and blocked,
    either right-click the app → Open → Open once, or run:

      xattr -dc "#{appdir}/Pokémon SRM Editor.app"
  EOS
end
