# Start a game in its own folder and record "last played" + play time in playtime.txt
# (UTF-16, "name<TAB>seconds<TAB>last played<TAB>game folder" per line; read by the launcher's game page).
param([Parameter(Mandatory)][string]$Target, [Parameter(Mandatory)][string]$Name, [string]$Folder = '', [switch]$NoLaunch, [int]$Add = 0)  # -NoLaunch/-Add: record only (testing)
$file = Join-Path $PSScriptRoot 'playtime.txt'
function Update([int]$add) {
  for ($try = 0; $try -lt 50; $try++) {   # the launcher or another game may have the file open: try again, and never write after a failed read
    try {
      $rows = New-Object System.Collections.Specialized.OrderedDictionary   # case-sensitive like the launcher
      if (Test-Path $file) {
        foreach ($l in [IO.File]::ReadAllLines($file, [Text.Encoding]::Unicode)) { $p = $l -split "`t"; if ($p[0]) { $rows[$p[0]] = @([int]$p[1], $p[2], $p[3]) } }
      }
      $old = $rows[$Name]; if (-not $old) { $old = @(0, '', $Folder) }   # the launcher keeps the folder of existing rows up to date
      $rows[$Name] = @(($old[0] + $add), (Get-Date).ToString('yyyy-MM-dd HH:mm'), $old[2])
      $lines = foreach ($k in $rows.Keys) { "$k`t" + ($rows[$k] -join "`t") }
      [IO.File]::WriteAllLines($file, [string[]]@($lines), [Text.Encoding]::Unicode)
      return
    } catch { Start-Sleep -Milliseconds 200 }
  }
}
$start = Get-Date
Update $Add   # last played = now
if ($NoLaunch) { exit 0 }
$p = Start-Process -FilePath $Target -WorkingDirectory (Split-Path $Target) -PassThru   # own folder as working dir (many VN engines need it)
# shortcut: only the process we started is timed; a game that relaunches itself (or a patcher shortcut) is under-counted
if ($p) { $p.WaitForExit(); Update ([int]((Get-Date) - $start).TotalSeconds) }
