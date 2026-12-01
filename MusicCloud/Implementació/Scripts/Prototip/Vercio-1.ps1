# 1
# El comanda principal "New-ADOrganizationalUnit -Name -Path"

# 2
# Fixos: el ruta (dc=musicclaud,dc=local)
# Variables: -name i -path

# 3
# Les dades del fixer (.csv) tendrara 
# name;path

# 4
# Les dades per crear el OU (nom y rutament)
# names;paths
# MusicCloud;dc=musicclaud,dc=local
# Usuaris;dc=musicclaud,dc=local

# 5
# Posibles situacion no normals (errors) 
# --> A: No pot crear parque, ja existeix. 
# --> B: La ruta no es valida.
# --> C: La ruta (path) de l'OU no és vàlida.

# 6
# Posibles solucions dels errors del punt 5
# A: Registrar el error i cancellar (sortir del script). 
# B: Registrar un avis i continuar amb la fila següent.
# C: Registrar els error i continuar amb la fila següent.


$estructura = Import-Csv ".\Dades\estructura.csv"

foreach ($fila in $estructura) {
    New-ADOrganizationalUnit -Name $fila.Nom -Path $fila.Ruta
}
