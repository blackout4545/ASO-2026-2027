$estructura = Import-Csv ".\estructura.csv"

foreach ($fila in $estructura) {
    New-ADOrganizationalUnit -Name $fila.Nom -Path $fila.Ruta
}
