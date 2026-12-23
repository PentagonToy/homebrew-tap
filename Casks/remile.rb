cask "remile" do
  version "0.1.1,402000"
  sha256 "b0864de454455820f49c192d14fc5ae3a051034a2d00a6796a34e42862de6413"
  url "https://github.com/PentagonToy/remile/releases/download/v#{version.csv.first}/remile-#{version.csv.first}-arm64.dmg?build=#{version.csv.second}"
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
