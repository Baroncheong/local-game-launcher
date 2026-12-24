# Pick files (mods, patches, saves...) and copy them into a game's folder; asks before replacing a file of the same name.
param([Parameter(Mandatory)][string]$Target, [string]$Name, [string[]]$Files)  # -Files: skip the dialog (testing)
. "$PSScriptRoot\ui.ps1"
$dir = if (Test-Path -LiteralPath $Target -PathType Container) { $Target } else { Split-Path -LiteralPath $Target }
if (-not $Files) {
  $dlg = New-Object System.Windows.Forms.OpenFileDialog -Property @{ Multiselect = $true; Title = (T '揀要加入「{0}」嘅檔案' $Name) }
  if ($dlg.ShowDialog() -ne 'OK') { exit 0 }
  $Files = $dlg.FileNames
}
$n = 0
foreach ($f in $Files) {
  $leaf = Split-Path -Leaf $f; $dest = Join-Path $dir $leaf
  if ([IO.Path]::GetFullPath($f) -eq [IO.Path]::GetFullPath($dest)) { continue }
  if ((Test-Path -LiteralPath $dest) -and -not (Confirm-Ui (T "遊戲資料夾已經有「{0}」。`n要用新嘅取代佢嗎？" $leaf) (T '加檔案') (T '取代'))) { continue }
  Copy-Item -LiteralPath $f $dest -Force; $n++
}
if ($n) { Show-UiMessage (T "加咗 {0} 個檔案入：`n{1}" $n $dir) (T '加檔案') }
