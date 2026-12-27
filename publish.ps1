# Викласти поточну гру в інтернет: https://bohdanvtk.github.io/rounds3d/ (оновлюється за 1-2 хв)
$site = $PSScriptRoot
$t = [IO.File]::ReadAllText("$site\..\rounds3d\index.html")
$t = ([regex]'</title>').Replace($t, '</title><link rel="icon" href="icon.ico">', 1)
# libraries are served from lib/: some networks block cdn.jsdelivr.net
$t = $t.Replace('https://cdn.jsdelivr.net/npm/three@0.170.0/build/three.module.js', './lib/three/three.module.js').Replace('https://cdn.jsdelivr.net/npm/three@0.170.0/examples/jsm/', './lib/three/addons/').Replace('https://cdn.jsdelivr.net/npm/peerjs@1.5.5/dist/peerjs.min.js', './lib/peerjs.min.js')
[IO.File]::WriteAllText("$site\index.html", $t, (New-Object Text.UTF8Encoding $false))
git -C $site add -A
git -C $site commit -m "Update game"
git -C $site push
