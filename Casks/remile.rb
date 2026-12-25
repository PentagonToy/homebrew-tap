cask "remile" do
  version "0.1.0,405000"
  sha256 "8bfc35d9eb1a2bca8da5e4e1e669a66c03b6ead1ea5468a7578fc6dab765af5e"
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
