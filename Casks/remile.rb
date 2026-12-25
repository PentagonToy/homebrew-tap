cask "remile" do
  version "0.1.0,404999"
  sha256 "7ca6ef5fca33484b2147326eb987faa6042ed28f9be25f3b84016d01bddc41ff"
  url "https://github.com/PentagonToy/remile/releases/download/v#{version.csv.first}/remile-#{version.csv.first}-#{version.csv.second}-arm64.dmg"
  name "remile."
  desc "Local document workspace for reading, writing and library search"
  homepage "https://github.com/PentagonToy/remile"
  depends_on macos: :sonoma
  depends_on arch: :arm64
  app "remile.app"
  binary "#{appdir}/remile.app/Contents/Resources/CLI/remile"

  caveats <<~EOS
    LaTeX compilation requires separately installed TeX tools.
    Documents and preferences remain after uninstalling remile.
  EOS
end
