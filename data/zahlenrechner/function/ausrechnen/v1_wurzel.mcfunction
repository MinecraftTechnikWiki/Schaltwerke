# Zeichen für Operator festlegen
data modify storage zahlenrechner:daten operator set value "√"

# Berechnung vorbereiten
scoreboard players operation .wurzel_x zahlenrechner = .zahl1 zahlenrechner
scoreboard players operation .wurzel_a zahlenrechner = .zahl1 zahlenrechner

# Ausrechnen
function zahlenrechner:ausrechnen/v1_wurzel_schritt

# Ergebnis zurückgeben
scoreboard players operation .ergebnis zahlenrechner = .wurzel_x zahlenrechner
execute store result storage zahlenrechner:daten ergebnis float 10 run scoreboard players get .ergebnis zahlenrechner