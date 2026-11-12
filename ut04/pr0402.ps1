# Bloque1: Tipado dinamico, estatico y tipos basicos
$recurso="8080"
Write-Host $recurso.GetType()

$recurso="Puerto http " 
Write-Host $recurso.GetType()

#2.- Forzando el tipado estatico
[int32]$maxconexiones=100
[bool]$firewallactivo=$true

Write-Host $maxconexiones.GetType()
$maxconexiones="cien"

# No se puede convertir el valor "cien" al tipo "System.Int32". Error: "La cadena de entrada no 
# tiene el formato correcto."
# En C:\ASO_2026\powershell\practica_ut04_3..ps1: 12 Carácter: 1
# + $maxconexiones="cien"
# + ~~~~~~~~~~~~~~~~~~~~~
#    + CategoryInfo          : MetadataError: (:) [], ArgumentTransformationMetadataException
#    + FullyQualifiedErrorId : RuntimeException
 

#3 - Números grandes y precisión financiera


[long]$tamanoBackup=2199023255552
Write-Host $tamanoBackup.GetType()

[decimal]$costeLicencia=149.95d
[decimal]$iva=31.49d
[decimal]$total=$costeLicencia + $iva

Write-Host $total



#4 - Cálculo de tiempos de ejecución (DateTime y TimeSpan)

[datetime]$fechaActual=Get-Date
[int]$ano=$fechaActual.Year
[datetime]$fechalimite=$fechaActual.AddDays(45)

Write-Host "Es el ano" $ano
Write-Host " $ano La cotrasena caducara en $fechalimite"


[datetime]$inicio=Get-Date

Start-Sleep -Seconds 3

[datetime]$fin=Get-Date

[timespan]$tiempoTotal=$fin-$inicio

Write-Host "Segundos transcurridos $($tiempoTotal.TotalSeconds)"


# Bloque 2: Manipulación de cadenas y expresiones regulares

#5

$servicio="Spooler"
$fecha=Get-Date

Write-Host '$servicio'
Write-Host "$servicio $($fecha.Day) " 

#6
$cadena=" El servidor {0} con IP {1} tiene un uso CPU del {2}% " -f "SRV-WEB01","10.0.1.15",85

Write-Host $cadena


#7

$lineaLog=" error_critico;SRV-DB01;192.168.10.50;Puerto_3306 "
$lineaSinEspacios=$lineaLog.trim()
$lineaRemplazada=$lineaLog.Replace('_',' ')
$lineaMayuscula=$lineaLog.ToUpper()
$campos=$lineaLog.Split(';')

Write-Host $lineaSinEspacios
Write-Host $lineaRemplazada
Write-Host $lineaMayuscula
Write-Host $campos[2]


#8

$codigoActivo = "SRV-2026-PROD-99"

$empiezaSRV= $codigoActivo -like "SRV*"  
$tieneNumeros= $codigoActivo -match "\d"
$remplazaNumeros= $codigoActivo -replace "\d", "x"
Write-Host $empiezaSRV
Write-Host $tieneNumeros
Write-Host $remplazaNumeros