$logsWeb = @"
POST /api/v1/auth/login?session=a8f93j2&token=expired [IP: 192.168.10.45] [Agent: Mozilla/5.0] [ERR-0040-AUTH]
GET /api/v2/products/search?q=laptop&sort=asc [IP: 10.0.2.15] [Agent: Chrome/110.0] [ERR-0200-OK]
DELETE /api/v1/admin/drop_table?confirm=true&force=1 [IP: 172.16.254.88] [Agent: ScriptBot/1.2] [ERR-0500-FATAL]
GET /api/v1/user/profile?id=9921&token=xyz [IP: 192.168.10.102] [Agent: Firefox/109.0] [ERR-0403-FORBIDDEN]
"@

$logsWeb=$logsWeb.Split("`n")

$reporte=foreach($logs in $logsWeb){
    if($logs -notmatch "ERR-0200-OK"){
        $partes= $logs.split(" ")
        $metodo= $partes[0].trim()
        $url=$partes[1].trim()
        $ip=$partes[3].trim()
        $agent=$partes[5].trim()
        $err=$partes[6].trim()
    

    # /api/v1/auth/login?session=a8f93j2&token=expired
        write-host "Procesamiento $url"
        $url_limpia=$url.split("?")[0]

    # 192.168.10.45]
        Write-Host "Procesamiento $ip"
        $ip_divida=$ip.Replace("]","").split(".")

        $parte_remplazada=$ip_divida[3] ="XXX"          
        $ip_completa=$ip_divida[0]+"."+$ip_divida[1]+"."+$ip_divida[2]+"."+$parte_remplazada  
    
    #[ERR-0040-AUTH]
        Write-Host "Procesamiento $err"
        $error_limpio=$err.Split("-")[1]

    #Guardamos los campos
        [PSCustomObject]@{
            Method = $metodo
            CleanPath=$url_limpia
            MaskedIP=$ip_completa
            ErrorCode=$error_limpio
        }
    }

}

$reporte |Export-Csv -Path "auditoria_web.csv" -Encoding UTF8 -NoTypeInformation
      