param (
    [Parameter(Mandatory = $true)]
    [ValidateSet("build", "rm")]
    [string]$ACTION
)

if ($ACTION -eq "build") {
    $baseTagsPath = Join-Path -Path $PSScriptRoot -ChildPath "baseTags.json"
    Get-Content -Raw -Path $baseTagsPath | ConvertFrom-Json | % { docker build -t khaos-bot:$_-test --build-arg TAG=$_ -f .\docker\dockerfile ./ }
} elseif ($ACTION -eq "rm") {
    docker image ls khaos-bot --format "{{.Repository}}:{{.Tag}}" | % { docker rmi $_ }
}