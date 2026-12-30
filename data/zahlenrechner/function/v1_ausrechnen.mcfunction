# Debug:
$tellraw @s "zahl1: $(zahl1), zahl2: $(zahl2), operator: $(operator)"

# Daten aus GUI auslesen und temporär in Datenspeicher und Scoreboard eintragen
$data modify storage zahlenrechner:daten zahl1 set value $(zahl1)
$data modify storage zahlenrechner:daten zahl2 set value $(zahl2)

$scoreboard players set .operator zahlenrechner $(operator)

execute unless score .operator zahlenrechner matches 6 store result score .zahl1 zahlenrechner run data get storage zahlenrechner:daten zahl1 100
execute unless score .operator zahlenrechner matches 6 unless score .operator zahlenrechner matches 4 store result score .zahl2 zahlenrechner run data get storage zahlenrechner:daten zahl2 100
execute if score .operator zahlenrechner matches 6 store result score .zahl1 zahlenrechner run data get storage zahlenrechner:daten zahl1 1
execute if score .operator zahlenrechner matches 6 store result score .zahl2 zahlenrechner run data get storage zahlenrechner:daten zahl2 1
execute if score .operator zahlenrechner matches 4 store result score .zahl2 zahlenrechner run data get storage zahlenrechner:daten zahl2 1
scoreboard players set .ergebnis zahlenrechner 0

# == Operatoren ==
# 1: + Plus"
# 2: - Minus
# 3: * Mal
# 4: / Geteil
# 5: % Modulo
# 6: ^ Potenz
# 7: √ Wurzel ziehen

# Zahlen basierend auf dem Operator ausrechnen
execute if score .operator zahlenrechner matches 1 run function zahlenrechner:ausrechnen/v1_add
execute if score .operator zahlenrechner matches 2 run function zahlenrechner:ausrechnen/v1_sub
execute if score .operator zahlenrechner matches 3 run function zahlenrechner:ausrechnen/v1_mul
execute if score .operator zahlenrechner matches 4 run function zahlenrechner:ausrechnen/v1_div
execute if score .operator zahlenrechner matches 5 run function zahlenrechner:ausrechnen/v1_mod
execute if score .operator zahlenrechner matches 6 run function zahlenrechner:ausrechnen/v1_pot
execute if score .operator zahlenrechner matches 7 run function zahlenrechner:ausrechnen/v1_wurzel

# Falls nötig, dass ergebnis wieder durch 100 teilen und mit 2 Kommastellen anzeigen
function zahlenrechner:v1_ergebnis_finalisieren

# Ergebnis ausgeben
# dialog show @s zahlenrechner:ausgabe
tellraw @s [\
    "Rechnung: ",\
    {nbt: "zahl1", storage: "zahlenrechner:daten"}, " ",\
    {nbt: "operator", storage: "zahlenrechner:daten"}, " ",\
    {nbt: "zahl2", storage: "zahlenrechner:daten"}, " ",\
    "= ",\
    {nbt: "ergebnis", storage: "zahlenrechner:daten"}\
]
