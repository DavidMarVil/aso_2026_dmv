
$logCrudo = @"
[INFO] ID:8842 :: 2023/11/01_10:00 :: User:admin_01 :: Action:Login_Success
[ERROR] ID:9921 :: 2023/11/01_10:05 :: User:guest_user :: Action:Auth_Fail (Pass)
[WARN] ID:8843 :: 2023-11-01 10:15 :: User:dev_team :: Action:Upload_Limit_Exceeded
[CRITICAL] ID:1001 :: 01-11-2023_10:20 :: User:ROOT :: Action:Service_Stop
"@

$lineas = $logCrudo.Split("`n")
$resultados=foreach ($cadena in $lineas) {

    if (-not $cadena.Trim().StartsWith("[INFO]")) {

        $datos = $cadena -split "::"

        $id = $datos[0].Replace("[","").Replace("]","").Replace("ID:","").Trim()

        $gravedad = $datos[0].Split("]")[0].Replace("[","").Trim()

        $usuario = $datos[2].Replace("User:","").Trim().ToLower()

        if ($usuario -eq "root") {
            $usuario = "administrator"
        }

    $fechaLimpia = $campo_fecha.replace('/', '-').replace('_', ' ').trim()
    
    $fecha_completa = $fechaLimpia.split(" ")[0]
    $hora_completa = $fechaLimpia.split(" ")[1]

    $hora = $hora_completa.split(':')[0]
    $minuto = $hora_completa.split(':')[1]
    $listaFecha = $fecha_completa.split("-")
    if ($fecha_completa[2] -eq '-') {  
        $dia = $listaFecha[0]
        $mes = $listaFecha[1]
        $anio = $listaFecha[2]
    } else {
        $anio = $listaFecha[0]
        $mes = $listaFecha[1]
        $dia = $listaFecha[2]
    }
    $fechaLimpia = Get-Date -Year $anio -Month $mes -Day $dia -Hour $hora -Minute $minuto

         [PSCustomObject]@{
            TimeStamp = $fechafinal
            Severity  = $gravedad
            User      = $usuario
            EventID   = $id
            Action    = $accion
        }

    }
}

$resultados | Export-Csv -Path ".\reporte_seguridad.csv" -NoTypeInformation -Encoding UTF8

