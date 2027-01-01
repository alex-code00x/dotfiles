Copy-Item -Path "config\nvim" -Destination "$env:LOCALAPPDATA\" -Recurse -Force -Verbose
# File
Write-Output "=======================File======================"
Copy-Item -Path "config\gitconfig" -Destination "$env:USERPROFILE\.gitconfig" -Force -Verbose
