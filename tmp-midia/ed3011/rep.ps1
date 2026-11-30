$base='https://raw.githubusercontent.com/carvalhojoaopedro31/apoliceseg.vercel.app/claude/project-thread-wqy649/tmp-midia/ed3011/'
$tmp='C:\Users\carva\Documents\ApoliceSeg-fotos-15dez-15jan\edicoes-3011'
New-Item -ItemType Directory -Force $tmp | Out-Null
$bk="$tmp\antes"; New-Item -ItemType Directory -Force $bk | Out-Null
$files = Get-ChildItem 'G:\Meu Drive\SEMANA *' -Recurse -File | Where-Object { $_.DirectoryName -like '*Story*' -and ($_.Name -eq '01.png' -or $_.Name -eq '01-story.png') }
$ok=0
foreach($f in $files){
  $day = Split-Path (Split-Path $f.DirectoryName -Parent) -Leaf
  $d = $day.Substring(0,10)
  if($d -lt '2026-12-07' -or $d -gt '2027-01-15'){ continue }
  $n = 's' + $d.Replace('-','') + '.png'
  $loc = "$tmp\$n"
  try { Invoke-WebRequest -UseBasicParsing -Uri ($base+$n) -OutFile $loc -ErrorAction Stop } catch { Write-Output "SEM ARQUIVO $d"; continue }
  Copy-Item $f.FullName "$bk\$d-$($f.Name)" -Force
  Copy-Item $loc $f.FullName -Force
  $ok++
  Write-Output ("OK $d " + (Get-Item $f.FullName).Length)
}
Write-Output "TOTAL $ok"
