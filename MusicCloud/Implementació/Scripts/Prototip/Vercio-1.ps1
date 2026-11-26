$estructura = Import-Csv ".\estructura.csv"

foreach ($fila in $estructura) {
    # Agafa la Nom i Ruta de les columnas, per agafa dadas cada fila.
    $nom = $fila.Nom
    $ruta = $fila.Ruta

    try {
        $OU = Get-ADOrganizationalUnit -Identity "OU=$nom,$ruta" -ErrorAction Stop # si hi ha un error, el script vagi al catch, aixi, si la OU no existeix, "$OU" queda buit i el "if" la crea.
    }
    catch {
        $OU = $null
    }

    if (-not $OU) {
        New-ADOrganizationalUnit -Name $nom -Path $ruta # Si el "Get" no tova el nom i rutament se crea el OU.
    }
}