 # ***Vercio-1***

# P1
# Que es el meu comanda principal:
# El comanda principal "New-ADOrganizationalUnit -Name -Path"

# P2
# Qual son Varables i Fixas:
# Fixos: el ruta (dc=musicclaud,dc=local)
# Variables: -name i -path

# P3
# Les dades del fixer (.csv) tendrara:
# name;path

# P4
# Les dades per crear el OU (nom y rutament):
# names;paths
# MusicCloud;dc=musicclaud,dc=local
# Usuaris;dc=musicclaud,dc=local

# P5
# Posibles situacions no normals (errors): 
# --> A: No pot crear parque, ja existeix. 
# --> B: La ruta no es valida.
# --> C: La ruta (path) de l'OU no és vàlida.

# P6
# Posibles solucions dels errors del punt 5:
# --> A: Registrar el error i cancellar (sortir del script). 
# --> B: Registrar un avis i continuar amb la fila següent.
# --> C: Registrar els error i continuar amb la fila següent.

# Codi Vercio-1:
$estructura = Import-Csv ".\Data\estructura.csv"

foreach ($fila in $estructura) {
    New-ADOrganizationalUnit -Name $fila.Nom -Path $fila.Ruta
}
