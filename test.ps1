# Získání uživatelského jména
$username = $env:USERNAME

# Zpráva, která bude přečtena
$message = "Vím, jak se jmenuješ, ty jsi $username"

# Inicializace text-to-speech
Add-Type -AssemblyName System.Speech
$speech = New-Object System.Speech.Synthesis.SpeechSynthesizer

# Předčítání zprávy
$speech.Speak($message)

# Volitelně: Zobrazení zprávy v konzoli (pokud chceš zachovat i vizuální výstup)
Write-Host $message