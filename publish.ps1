# Викласти поточну гру в інтернет: https://bohdanvtk.github.io/rounds3d/ (оновлюється за 1-2 хв)
$site = $PSScriptRoot
$t = [IO.File]::ReadAllText("$site\..\rounds3d\index.html")
$t = ([regex]'</title>').Replace($t, '</title><link rel="icon" href="icon.ico">', 1)
[IO.File]::WriteAllText("$site\index.html", $t, (New-Object Text.UTF8Encoding $false))
git -C $site add -A
git -C $site commit -m "Update game"
git -C $site push
