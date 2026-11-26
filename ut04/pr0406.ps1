$inventarioCrudo = @"
DEV-01 | MAC:00-1A-2B-3C-4D-5E | RAM:512MB | SN:a1b2 | STATUS:ACTIVE
switch_core_02 | MAC:001a.2b3c.4d5f | RAM:2GB | SN:X9Y8Z | STATUS:MAINTENANCE
router-edge-03 | MAC:00-1A-2B-3C-4D-60 | RAM:1024MB | SN:f4e3d2 | STATUS:ACTIVE
core_switch_04 | MAC:00:1a:2b:3c:4d:61 | RAM:4GB | SN:7m8n | STATUS:RETIRED
"@

$inventarioDividido=$inventarioCrudo.Split("`n")
foreach ($linea in $inventarioDividido) {
    if($linea -notmatch "RETIRED"){
        $partes=$linea.split("|")
        $dispositivo=$partes[0].trim()
        $dirmac=$partes[1].trim()
        $ram=$partes[2].trim()
        $numeroSerie=$partes[3].trim()
        $estado=$partes[4].trim()

        # DEV-01 
        Write-Host "Procesamiento $dispositivo"
        $dispositivo_procesado=$dispositivo.ToLower().replace("_","-")

        # MAC:00-1A-2B-3C-4D-5E 
        write-host "Procesamiento $dirmac"
        $dirmac=$dirmac.Replace("-","").Replace(".","").Replace(":","")
        $mac_procesada=$dirmac.Replace("MAC","")
        $mac_procesada.Substring(0,2)+":"+$mac_procesada.Substring(2,3)
        # RAM:512MB
         write-host "Procesamiento $ram"
        $ram_procesada=$ram.Replace("RAM:","")

        # SN:a1b2 
         write-host "Procesamiento $numeroSerie"
        $numeroSerie_procesado=$numeroSerie.Replace("SN:","")

        # STATUS:
         write-host "Procesamiento $estado"
         $estado_procesado=$estado.Replace("STATUS:","")

        [PSCustomObject]@{
            Device= $dispositivo_procesado
            MAC=$mac_procesada
            RAM=$ram_procesada
            SerialNumber=$numeroSerie_procesado
            Status=$estado_procesado
        }
        
    }   
}

#$reporte | Export-Csv -Path "inventario_red.csv" -Encoding UTF8 -NoTypeInformation