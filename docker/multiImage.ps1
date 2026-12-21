param (
    [Parameter(Mandatory = $true)]
    [ValidateSet("build", "rm")]
    [string]$ACTION
)

if ($ACTION -eq "build") {
    "alpine", "slim", "trixie", "bookworm" | % { docker build -t khaos-bot:$_-test --build-arg TAG=$_ -f .\docker\dockerfile ./ }
} elseif ($ACTION -eq "rm") {
    docker image ls khaos-bot --format "{{.Repository}}:{{.Tag}}" | % { docker rmi $_ }
}