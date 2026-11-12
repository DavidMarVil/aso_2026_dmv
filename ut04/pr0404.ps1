$logCrudo = @"
[INFO] ID:8842 :: 2023/11/01_10:00 :: User:admin_01 :: Action:Login_Success
[ERROR] ID:9921 :: 2023/11/01_10:05 :: User:guest_user :: Action:Auth_Fail (Pass)
[WARN] ID:8843 :: 2023-11-01 10:15 :: User:dev_team :: Action:Upload_Limit_Exceeded
[CRITICAL] ID:1001 :: 01-11-2023_10:20 :: User:ROOT :: Action:Service_Stop
"@

$logCrudo=$logCrudo.Split("`n")

$reporte=foreach ($linea in $logCrudo){
    if( $linea -notmatch "INFO" ){
        $parte=$linea -Split "::"
        $categoria=$parte[0].Trim()
        $fecha=$parte[1].Trim()
        $usuario=$parte[2].Trim()
        $accion=$parte[3].trim()

        # [INFO] 
        Write-Host "Procesamiento $categoria"
        $categoria=$categoria.Replace("[","").Replace("]","")
        $categoria_procesada=$categoria.Split(" ")[0]

        # ID:8842 
        Write-Host "Procesamiento $categoria"
        $id=$categoria.Split(" ")[1]
        $id_procesado=$id.Replace("ID:","")

        # 2023/11/01_10:00
       Write-Host "Procesamiento $fecha"
       $fecha_divida=$fecha.Replace("/","-").Replace("_"," ").split("-").split(" ").split(":")
       if($fecha_divida[0].Length -eq 4){
            $anio=$fecha_divida[0]
            $mes=$fecha_divida[1]
            $dia=$fecha_divida[2]

        }else{
            $anio=$fecha_divida[2]
            $mes=$fecha_divida[1]
            $dia=$fecha_divida[0]
        }
            $hora=$fecha_divida[3]
            $minuto=$fecha_divida[4]
                 
        $fecha_procesada=Get-Date -Year $anio -Month $mes -Day $dia -Hour $hora -Minute $minuto

       # User:admin_01
        Write-Host "Procesamiento $usuario"
       $usuario_procesado=$usuario.ToLower().replace("user:","").replace("root","administrator")

       # Action:Login_Success
        Write-Host "Procesamiento $accion"
       $accion_procesada=$accion.Replace("Action:","")

    [PSCustomObject]@{
        TimeStamp = $fecha_procesada
        Severity = $categoria_procesada
        User = $usuario_procesado
        EventID= $id_procesado
        Action = $accion_procesada
    }
    }
}

$reporte | Export-Csv -Path "reporte_seguridad.csv" -Encoding UTF8 -NoTypeInformation
