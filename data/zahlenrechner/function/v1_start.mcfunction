# Punkte-Ziel für den Zahlenrechner erstellen
scoreboard objectives add zahlenrechner dummy
# scoreboard objectives setdisplay sidebar zahlenrechner  # Punkte-Ziel am linken Bildschirmrand einfügen

# die weichtigsten Variablen in das Punkte-Ziel einfügen
scoreboard players set .zahl1 zahlenrechner 0
scoreboard players set .zahl2 zahlenrechner 0
scoreboard players set .operator zahlenrechner 0

# Konstanten erstellen
scoreboard players set #2 zahlenrechner 2
scoreboard players set #100 zahlenrechner 100
scoreboard players set #10000 zahlenrechner 10000

# Datenspeicher für die Unterstützung von rationalen Zahlen initialisieren
data merge storage zahlenrechner:daten {zahl1: 0, zahl2: 0, operator: "", ergebnis: 0}
# data multiscoreboard toggle storage zahlenrechner:daten

# Gegenstand zum Öffnen des Rechners verteilen
give @a[distance=..10] minecraft:stick[minecraft:custom_data={id:"zahlenrechner:v1_starten"}, minecraft:consumable={consume_seconds:0.05}, minecraft:use_cooldown={seconds:0.5}, item_name="Zahlenrechner", lore=[["", {text: "Rechtsklicken", bold: true}, ", um den Zahlenrechner zu öffnen"]]]
