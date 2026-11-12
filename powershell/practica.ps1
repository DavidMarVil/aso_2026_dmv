
# 1
$nombreServidor = "SRV-DB01"
$direccionIP = "192.168.1.10"
$sistemaOperativo = "Windows Server 2022"
$estado = "ACTIVO"
$mensaje= $nombreServidor +" " + $direccionIP +" "+ $sistemaOperativo +" "+ $estado
Write-Host $mensaje

# 2
$nombre = "FERNANDO ALONSO"

$nombre.ToLower()
$nombre.Substring(0,1) + $nombre.Substring(1).ToLower()

$nombre=$nombre.Split(" ")
$nombre[0].Substring(0,1)+"."+$nombre[1].Substring(0,1)+"."

# 3
$codigo = "SRV-2026-PROD-7"
$codigo.StartsWith("SRV")
$codigo -match "\d"
$codigo -replace "\d","X"
$codigo.Substring($codigo.Length-3)
$codigo.Split("-")[1]

#4
Get-Date 
$fecha=Get-Date
$fecha.AddDays(45)
$fecha.ToString("dd/MM/yyyy")
$fecha.AddDays(45).ToString("dd/MM/yyyy")
$fecha.AddDays(45) - $fecha

#5
$usuario = " EMPRESA\Fernando.Alonso@empresa.com "
$usuario.Trim().ToLower().Replace("\"," ").Replace("@"," ").Split(" ")[1].Replace(".","")


#6
$servidor = "SRV-DB01"
$ip = "192.168.1.10"
$estado = "ACTIVO"

$servidor.StartsWith("SRV")

if( $estado -eq "ACTIVO" ){
    Write-Host $ip
}

if ($servidor -like "SRV*" -and $estado -eq "ACTIVO"){
    Write-Host $ip
}else {
    Write-Host "Estado incorrecto"
}

$nombre= "SRV-WEB01"
$ip = "192.168.1.20"
$estado = "ACTIVO"

# Guardar información y crear objetos con [PSCustomObject].
$resultados=@()
$resultado=[PSCustomObject]@{
    Nombre = $nombre
    IP=$ip
    estado=$estado
}

$resultados += $resultado
$resultado

#2
$usuario1 = "Fernando"
$usuario2 = "Carlos"
$usuario3 = "Laura"

$usuarios=@()

$usuario= [PSCustomObject]@{
    Nombre = $usuario1
    Departamento = "Informatica"
}
$usuarios += $usuario

$usuario=[PSCustomObject]@{
    Nombre= $usuario2
    Departamento="Recursos humanos"
}
$usuarios += $usuario

$usuarios | Format-Table -AutoSize

$servidores=@()

$servidor=[PSCustomObject]@{
    Server1 = "Apache"
    Server2 = "FTP"
}
$servidores += $servidor
$servidores | Format-Table -AutoSize

# Variables y cadenas
# 1
$nombre = "Fernando"
$edad = 25
$ciudad = "Madrid"

Write-Host "$nombre tiene $edad años y vive en $ciudad"

# 2
$usuario="FERNANDO ALONSO"
$usuario.ToLower()
$usuario.Substring(0,1)
$usuario.Length

#2 Codiciones (if)
#4
$usuario="admin"
if ($usuario -eq "admin") {
    Write-Host "Acceso permitido"
}else{
    Write-Host "Acceso denegado"
}

#5 
$estado="ACTIVO" 
if($estado -eq "ACTIVO"){
    Write-Host "Servidor funcionando"
}elseif ($estado -eq "INACTIVO") {
    Write-Host "Servidor inactivo"
}else{
    Write-Host "Estado desconocido"
}

#6
$nombre = "SRV-WEB01"
$estado = "ACTIVO"
if($nombre.StartsWith("SRV") -and $estado -eq "ACTIVO"){
    Write-Host "Servido correcto"
}

# 3 Arrays y bucles 
#7
$usuarios = @("Fernando", "Carlos", "Laura", "David")
$usuarios.Count
foreach ($usuario in $usuarios) {
    $usuario
}

#8
$usuarios = @("admin", "carlos", "root", "laura")

foreach ($usuario in $usuarios) {
    if($usuario -ne "admin" -and $usuario -ne "root"){
        $usuario
    }
}

# Objetos PowerShell

# 10

$objeto=[PSCustomObject]@{
    Nombre = "SRV-WEB01"
    IP = "192.168.1.20"
    Estado = "ACTIVO"
}
$objeto

# 11

$servidores=@()

servidor=[PSCustomObject]@{
    server = "SRV-WEB02"
}

$servidores += $servidor

servidor=[PSCustomObject]@{
    server = "SRV-WEB03"
}

$servidores += $servidor

$servidores