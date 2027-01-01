New-Item -ItemType Directory -Force -Path "$env:LOCALAPPDATA\nvim" | Out-Null
New-Item -ItemType Directory -Force -Path "$env:USERPROFILE\.codex" | Out-Null

Copy-Item -Path "nvim\*" -Destination "$env:LOCALAPPDATA\nvim" -Recurse -Force -Verbose
Copy-Item -Path "codex\*" -Destination "$env:USERPROFILE\.codex" -Recurse -Force -Verbose

Write-Output "=======================File======================"
Copy-Item -Path "gitconfig" -Destination "$env:USERPROFILE\.gitconfig" -Force -Verbose
