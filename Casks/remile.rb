cask "remile" do
  version "0.1.2,402999"
  sha256 "29b4321f4c302f68b5b1dbce1de7bccce83b348dfee88964ac62a6d2311e45a5"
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
