while($true) {
  $StartTime = Get-Date
  $EndTime = $STartTime.AddSeconds(15)
  Test-Connection -ComputerName 1.1.1.1,8.8.8.8,8.8.4.4 -count 1
  Start-Sleep -Seconds $( [int]( New-TimeSpan -End $EndTime ).TotalSeconds )
  Echo ""
  Get-Date -Format "MM/dd/yyy HH:mm K"  
}