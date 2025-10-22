# Získání uživatelského jména
$username = $env:USERNAME

# Zpráva k přečtení
$message = "Vím, jak se jmenuješ, ty jsi $username"

# Inicializace text-to-speech
Add-Type -AssemblyName System.Speech
$speech = New-Object System.Speech.Synthesis.SpeechSynthesizer

# Pokus o nastavení českého hlasu
$czechVoice = $speech.GetInstalledVoices() | Where-Object { $_.VoiceInfo.Culture.Name -like "cs-CZ" } | Select-Object -First 1
if ($czechVoice) {
    $speech.SelectVoice($czechVoice.VoiceInfo.Name)
} else {
    # Pokud český hlas není dostupný, použije výchozí hlas
    Write-Host "Český hlas není nainstalován, použit výchozí hlas."
}

# Předčítání zprávy
$speech.Speak($message)

# Volitelně: Zobrazení zprávy v konzoli
Write-Host $message
