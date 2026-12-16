# Run from PowerShell in the Android Confessional project. No force pushes or file deletions.
[CmdletBinding()]
param([switch]$CheckOnly, [switch]$AvailableOnly)
$ErrorActionPreference='Stop'
$root=$PSScriptRoot
Set-Location -LiteralPath $root
$origin='https://github.com/pimdx/androidconfessional.git'
$base='8facfb2c7534f9415bf0c8ee1113a0ee1daab90e'
$rows=@'
5096485||AndroidConfessional-Project-v0.3.pdf
309186|a43083fb7313f18d7b2cd21ac94580dea318a00e3c60ffd516643cd451c2c3fd|image(2).webp
2917413|36467a207cf19184707e9e3bb9ee47f3472368c7a8e23157e698936c75cd9361|Rainbound Android at the Glass Door.png
2647603|66e107aa714440091ab8ae0b7a0166b51bd364168180e95f8a99dd019e6ffe37|Blackout Android Sister Pressed to Rainy Glass.png
2910736|1106975192fa7bd1968b8c07d207ee371dcf6ba9951eb0e96fd9d09ab39d642c|Anxious Android Sister Against Rainy Glass.png
2593864|496630b5f9e251285ef93739a41dfbf0f653ee9c839d5907a2665a8715a6b149|Veiled Porcelain Android in Glass Confessional.png
2525628|9aee665bb04f0775b69df9605a61ae5f151289e6bc82e9aad2135d722191b98d|Veiled Porcelain Android in a Rainy Confessional.png
2506727|919ca06f118ff5de4fe2e46fd925647e86348187816923c349436e86eb3c731a|Veiled porcelain android in rainy confessional.png
2749541|5927f137a91d0a8b90f90808eeea819cfeaaa89b5235be6b40303544cc968897|Veiled porcelain sister in neon rain.png
2692806|290a13372077aec5c4e1ec0546f83c4385b980ffbd88196c0d6785204ce58ca6|Veiled porcelain android in a phone booth.png
2761408|5f3f5eb7f39b93ab47a0aebddccdbe98753ebdbf6fefe834ffbd526084074849|Pearly Veiled Android in the Rain.png
2999982||Rainlit Android Behind a Pearly Veil.png
2908072||Veiled Android in Rainy Confessional.png
309186||image(1).webp
859795||AndroidConfessional-Project-v0.2(1).pdf
12997|734f47837fc7d835fd3cc8d189ee81f9f865370b171cb6c7939155c50b6de7ac|ABOUT(1).md
859795|e4c571ee43f952bf505371620662802e318140892dab11372fc9cef0b92210d6|AndroidConfessional-Project-v0.2.pdf
2423148||Three renderings of a cyberpunk android nun.png
5127|6232ce6d9d183b55304130fbfd6a9bb6f5105b75452e74576085543d927123a6|POSSIBILITIES.md
13679|a559318eb2074b4ed79f0c1a9ffb14cd7b4a9319d9e2a1433f314b87831bec34|ABOUT.md
861891||AndroidConfessional-Project.pdf
6268179|6f8c04ae77d2f1cc7e6131796710c058b82f61decc8f6c0ed8e41dee3e2e478e|AndroidConfessional-Project.docx
53561671|d267faec2632b5bb35e7d620100151f46a8fe90d34da6765f511c5407e7e4a3b|AndroidConfessional-PNGs.zip
1100311|495ba7bf2c8e0f35d7569cb328169c09b2a4ad6868c1187e5265570caab7e890|AndroidConfessional-PNGs/Veiled android with simplified joints.png
1100281|6d05e0dab06da1a65f47c28d71b0a8c5725d4fa2361223cd9d6ffe5f1aea0524|AndroidConfessional-PNGs/Luminous white veil over android figure.png
1160901|44f63e64ce3045396a55c7b25c18a3ab483a13621016561d9ab20c8936c7484b|AndroidConfessional-PNGs/Satin black android with sheer veil.png
900865|08dcb49466d1cb8a8d600decbc4afcbd4e9ace71b543311a09fcc36790c5b433|AndroidConfessional-PNGs/Ivory Veiled Sci-Fi Nun, Rear View.png
1026612|fd1e95a10c644f9ec4d253cf5999022bf4d55bc23520e572f3c3f0e90f636837|AndroidConfessional-PNGs/Graphite-Seamed Android in White Veil.png
1026612|fd1e95a10c644f9ec4d253cf5999022bf4d55bc23520e572f3c3f0e90f636837|AndroidConfessional-PNGs/Graphite-Seamed Porcelain Android in White Veil.png
1058462|f0fe84d560a70c57f4884ad681a3f0035720dd188b5a736cd984e05e3afe0e94|AndroidConfessional-PNGs/Warm peach android with black cross.png
1058462|f0fe84d560a70c57f4884ad681a3f0035720dd188b5a736cd984e05e3afe0e94|AndroidConfessional-PNGs/Veiled Peach Android in Black Cross.png
1027728|235cfdb3eb3844913fe20ba22633df64b6c14f69f7a422f234a6e689e4d15964|AndroidConfessional-PNGs/Android nun in a black cross costume.png
1065465|831fbb5d416da56847ad84a88f2f2d5f2d1f70c16231617e014b4c501a4ae1de|AndroidConfessional-PNGs/Pearl-ivory android nun with black cross.png
1896806|e0ddeb0f16802555ddb35323c58e2a16dda628679936d1256571920927177439|AndroidConfessional-PNGs/Three gothic cyberpunk android attendants.png
1377163|7f475135b3cd2ad604caaa513233b7de551b5566191db32efd4537177fc9989f|AndroidConfessional-PNGs/Retro Pixel Android in Ivory Armor.png
1362603|db627fb49260dd341de6eed6232cec15780d7bdeec5b25481f9a96afc525afa0|AndroidConfessional-PNGs/Veiled Porcelain Android Nun.png
8409|770690ed1f51101f2b69125c8a460421069357a78ccf4e240c9ec94c4c8c237c|AndroidConfessional-PNGs/Cross-guide.png
229|9b4e2754ed358e2ef83de31e8e47e68bc85d1f91115f6bd274c9ab2ccd2a6b75|Cross-guide.svg
1352477|187ce0f9ae2b0ba6c0bf372c15e412cea5f1dff61f2b0daeb7fe1550515da691|AndroidConfessional-PNGs/Android torso with glossy cross.png
421293|cec5813b1df6b889522b96a06b333f554198e061489fad5b09aa9ae639043fb1|AndroidConfessional-PNGs/Chest-reference.png
76454|76664a15a5a05892071cde962c07422846a7cda6ce23e69f49c1d1f1820547a4|Crossbar-mask.svg
1019900|f1cfb48b61448e82f68d33ef26d2f328fae30640aef43c2851c8b167683934ca|AndroidConfessional-PNGs/Veiled Android with a Glossy Black Cross.png
1785388|e2eefde28e0d2f25fde3e1ee6e8b72ce5a29e9346b9302067fa76b129293fb83|AndroidConfessional-PNGs/Ivory Android Twins, Ruby and Jet-Black Crosses.png
1724458|5833b01fde333fd5d6f66ddf11d52428207618f34a6df3c72020bc0998926a44|AndroidConfessional-PNGs/Red and black android duo.png
2058782|5b4135e1175469b58e85209cfc430b7bb0607589a9e3c4d5a145710e3170d007|AndroidConfessional-PNGs/Matte ivory androids with gold crosses.png
1143486|441568851c01022bc75f495ed3c5191d1289d83e59b9bb3052d5e22d9db7cbd0|AndroidConfessional-PNGs/Ivory Android with Ruby Back Panel.png
1245662|68c4e166727f2918610157b05530d3d4ec6742901823e11ded483986dca664bc|AndroidConfessional-PNGs/Gothic porcelain android nun, rear view.png
2078237|aa4dd02082defda733a6f1ab394532d1803732b3ddfc1d8f9b1642db8042d53c|AndroidConfessional-PNGs/Ruby and black cross-armored androids.png
1409000|c3e24384d0b207818e38bae7a3fbfba0984c6b6856c4b4104ca006d37ff82ff4|AndroidConfessional-PNGs/Veiled Porcelain Android Nun Portrait.png
2068440|f2b942fb2e8ad27f5488a041ab36671928d273cfc8316ac68422289934080c5c|AndroidConfessional-PNGs/Five crystal androids in gothic veils.png
2393522|72544936961d80e428456864cd7e9bdfab7653326215797ad38fecd2c1e37e6e|AndroidConfessional-PNGs/Gothic Glass Android Lineup.png
2266935|fd1062cb8cdf293469a5d2b2ac7a09e470a4d0f6eac1a44db44d9823f46bde94|AndroidConfessional-PNGs/Five Gothic Android Nuns in Formation.png
2019787|6d352efef15eb1d69d858c563afcb33316d2001c6d9d3d1086e0fa3eb8e5b3ff|AndroidConfessional-PNGs/Five Gothic Android Nuns.png
1852151|a58ccc2cec093741f16f8717d556a487b6bf36c3fa371ab95e8b2ba4745b0a75|AndroidConfessional-PNGs/Five cyberpunk android nuns in pixel art.png
1804660|d4cca75426e49ec995231e862a42950e595c7f1d8e8ab6b8f1c56faaa339be3c|AndroidConfessional-PNGs/Five gothic android nun sprites.png
1354079|df188b4e5729c0d8a45f5ab63e6d37214f4b075c094839ecb3827ec9c939ea6b|AndroidConfessional-PNGs/Restored black garment beneath a white robe.png
1347211|847d67ea816f04cf2fea25c76de5a104fee3cc5a9f921abb1725a88515bfe140|AndroidConfessional-PNGs/Five Android Sprites, One Robe Edit.png
1085770|6fa16dd693ec219e685ad5293118088e47567a849a71a1e7320f71f84a2dafd9|AndroidConfessional-PNGs/Tailored belts, white robe sprites.png
1080947|0d7730e8fa6f04a33fa03d0dac8f88c69e61535107cfba6c4b72efbb61bde713|AndroidConfessional-PNGs/Flowing white robe back panel.png
1084417|7437f49098309f6dafa0e5c8c1f49eff9cea3f39b3058cc6b416f075a18625e2|AndroidConfessional-PNGs/Five android sprites in black bandeaus.png
1137725|2deb67338ccec8dc437d10d71f5e237c8b5a262b84c609e896e5d7bf0ed573bf|AndroidConfessional-PNGs/Five-pose porcelain android sprite sheet.png
853369|2efa2080c068005d3baf9a7ab8a40e0bdc6044013bbbd1e7154ff6610e3a1db7|AndroidConfessional-PNGs/Eight-pose android sprite sheet.png
896095|86df9261d206905b58de94a8b5cbcbef6227630d95b06efefed8c45fd3dc569c|AndroidConfessional-PNGs/Eight-pose android character sprite sheet.png
758367|c8d836ed4fa2de9fca1d49cc03811ae512af1792b94e464ed8ef5cab9b8c7408|AndroidConfessional-PNGs/Eight-profile android pixel sprite sheet.png
1116490|23e075537878b5017808012a98598cb7d57853ee55599e3e380f7586c72df5c2|AndroidConfessional-PNGs/Eight android poses in robes and swimsuits.png
1026001|64e5639a09f44e0c9d23879a4a02abd9eab8b250991c0b071e3f805993776a62|AndroidConfessional-PNGs/Eight-pose pixel android sprite sheet.png
10222||image.webp
'@ -split '\r?\n'
function Invoke-ProjectGit {
    $output = & git @args
    if ($LASTEXITCODE -ne 0) {throw "Git failed during $($args[0]). No force push will be attempted."}
    $output
}
if (!(Test-Path -LiteralPath '.git') -or (Invoke-ProjectGit branch --show-current) -ne 'master') {throw 'Run in the project on master.'}
if ((Invoke-ProjectGit remote get-url --push origin) -ne $origin) {throw 'Unexpected GitHub destination.'}
if (Invoke-ProjectGit diff --cached --name-only) {throw 'The index has staged changes. Review them before syncing.'}
$head=Invoke-ProjectGit rev-parse HEAD
if ($head -ne $base) {
    if ((Invoke-ProjectGit log -1 --format=%s) -ne 'Import Android Confessional artwork and documents from ChatGPT' -or (Invoke-ProjectGit merge-base $head $base) -ne $base) {throw 'Branch has changed. Review it before syncing.'}
}
$inbox=Join-Path $root 'CloudImport'
$lookup=@{}
$zips=@()
Add-Type -AssemblyName System.IO.Compression.FileSystem
function Add-CloudCandidate($key,$value){
    if (!$lookup.ContainsKey($key)) {$lookup[$key]=$value}
}
if (Test-Path -LiteralPath $inbox){
    foreach($f in Get-ChildItem -LiteralPath $inbox -Recurse -File){
        Add-CloudCandidate "$($f.Name)|$($f.Length)" $f
        if ($f.Extension -eq '.zip' -and $f.Name -ne 'AndroidConfessional-PNGs.zip'){
            $archive=[IO.Compression.ZipFile]::OpenRead($f.FullName)
            $zips+=$archive
            foreach($entry in $archive.Entries){
                if ($entry.Name) {Add-CloudCandidate "$($entry.Name)|$($entry.Length)" $entry}
            }
        }
    }
}
$missing=@()
$paths=@()
$pending=@()
foreach($row in $rows){
    $size,$sha,$dest=$row.Split('|')
    $name=[IO.Path]::GetFileName($dest)
    $path=Join-Path $root $dest
    $candidate=$null
    if (Test-Path -LiteralPath $path){
        $file=Get-Item -LiteralPath $path
        if ($file.Length -eq [long]$size) {
            if ($sha -and (Get-FileHash -LiteralPath $path).Hash -ne $sha) {throw "Local file has changed: $dest"}
            $paths+=$dest
            continue
        }
        if ($name -ne 'AndroidConfessional-Project-v0.3.pdf' -or (Get-FileHash -LiteralPath $path).Hash -ne '736F4B3D795306FD819B70379FC0277D1F1566A87CC8D3B1B30A4730839BBEDB') {throw "Size mismatch, preserving local file: $dest"}
        # Keep the approved local PDF and retain the cloud export separately.
        $dest="archive/cloud/$name"
        $path=Join-Path $root $dest
        if(Test-Path -LiteralPath $path){
            if((Get-Item -LiteralPath $path).Length -ne [long]$size){throw "Unexpected file: $dest"}
            $paths+=$dest
            continue
        }
    }
    $candidate=$lookup["$name|$size"]
    if (!$candidate) {$missing+=$name; continue}
    $pending+=[pscustomobject]@{Source=$candidate;Path=$path;Hash=$sha;Size=[long]$size}
    $paths+=$dest
}
Write-Host "$($paths.Count) of $($rows.Count) cloud filenames accounted for."
if ($missing.Count) {
    Write-Host 'Files still needed in CloudImport:'
    $missing | ForEach-Object { Write-Host "  $_" }
    if (!$AvailableOnly -and !$CheckOnly) {throw 'Incomplete cloud download. No changes staged.'}
}
if ($CheckOnly) {foreach ($z in $zips){$z.Dispose()};return}
foreach ($p in $pending){
    [void][IO.Directory]::CreateDirectory([IO.Path]::GetDirectoryName($p.Path))
    if ($p.Source -is [IO.FileInfo]) {[IO.File]::Copy($p.Source.FullName,$p.Path,$false)}
    else {[IO.Compression.ZipFileExtensions]::ExtractToFile($p.Source,$p.Path,$false)}
    if ((Get-Item -LiteralPath $p.Path).Length -ne $p.Size -or ($p.Hash -and (Get-FileHash -LiteralPath $p.Path).Hash -ne $p.Hash)){throw "Could not verify $($p.Path)"}
}
foreach ($z in $zips){$z.Dispose()}
$changed=Invoke-ProjectGit diff --name-only $base HEAD
foreach($entry in $changed){if($entry -notin $paths){throw "Unrelated commit detected: $entry"}}
$remote=Invoke-ProjectGit ls-remote --exit-code origin refs/heads/master
$remoteId=($remote -split '\s+')[0]
if ($remoteId -ne $head -and $remoteId -ne $base) {throw 'Remote master has changed. Review it before pushing.'}
Invoke-ProjectGit -c core.autocrlf=false add -- @paths
$staged=Invoke-ProjectGit diff --cached --name-only
foreach ($entry in $staged){if ($entry -notin $paths){throw "Unexpected staged file: $entry"}}
if ($staged) {
    Invoke-ProjectGit -c core.autocrlf=false commit -m 'Import Android Confessional artwork and documents from ChatGPT'
}
$commit=Invoke-ProjectGit rev-parse HEAD
if ($commit -ne $remoteId) {Invoke-ProjectGit push origin HEAD:refs/heads/master}
$remote=Invoke-ProjectGit ls-remote --exit-code origin refs/heads/master
if (($remote -split '\s+')[0] -ne $commit){throw 'Could not verify remote commit.'}
Write-Host "Verified remote master at $commit. $($paths.Count) of $($rows.Count) files included."
