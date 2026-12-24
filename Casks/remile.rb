cask "remile" do
  version "0.1.2,403005"
  sha256 "96c9084e50a12e717fc74033b6f612f42cb88a31f2476483170653e7065cbe34"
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
