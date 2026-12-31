(Get-Counter '\GPU Process Memory(*)\Dedicated Usage').CounterSamples |
  Where-Object CookedValue -gt 10MB |
  ForEach-Object {
    $procId = [int]($_.InstanceName -replace '^pid_(\d+).*', '$1')
    [pscustomobject]@{
      Program = (Get-Process -Id $procId -ErrorAction SilentlyContinue).ProcessName
      PID     = $procId
      VRAM_MB = [math]::Round($_.CookedValue / 1MB)
    }
  } | Sort-Object VRAM_MB -Descending | Format-Table -AutoSize