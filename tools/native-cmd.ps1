param(
    [Parameter(Mandatory = $true)]
    [ValidateSet("inspect", "setup", "setupopen", "startlevel", "gameopen", "auto", "open")]
    [string]$Command
)

$ErrorActionPreference = "Stop"

$trigger = "F:\MotoGP19-MultiRE\work\native-trigger.txt"
$log = "F:\MotoGP19-MultiRE\work\native-mod.log"

Set-Content -LiteralPath $trigger -Value $Command -NoNewline
Write-Host "Commande '$Command' ecrite dans $trigger"
Write-Host "Le mod la lit en jeu (au menu ou au planning), puis ecrit dans $log"
Write-Host "Suivre le log : Get-Content '$log' -Wait"
