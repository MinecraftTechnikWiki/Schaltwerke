# Punkte-Ziel löschen
scoreboard objectives remove zahlenrechner

# Inhalt des Datenspeichers löschen
data remove storage zahlenrechner:daten zahl1
data remove storage zahlenrechner:daten zahl2
data remove storage zahlenrechner:daten operator
data remove storage zahlenrechner:daten ergebnis

# Gegenstand zum Öffnen des Rechners zurücknehmen
clear @a minecraft:stick[minecraft:custom_data={id:"zahlenrechner:v1_starten"}]
