#1
$sys= "Windows Server"

 $sys.ToUpper()

#2
$user = "ADMINISTRATOR"
 $user.ToLower()

#3
$ip = " 192.168.1.10 "
 $ip.Trim()

#4
$mac = "00 AA 11 BB 22 CC"
 $mac.Replace(" ","")

#5
$pass = "P@ssw0rd123"
$pass.Length


#Ejercicio 2: Reemplazo y sustitución
#6

$fecha = "2023.10.05"
$fecha.Replace(".","-")

#7
$web = "www.miempresa.es"
 $web.Replace(".es",".com")

#8
$tarjeta = "1234-5678-9012-3456"
$tarjeta.Substring(0,15) + "XXXX"

#9
$rutaLinux = "/home/usuario/docs"
 $rutaLinux.Replace("/","\")

#10
$valor = "(Software)"
 $valor.Replace("(","").Replace(")","")


#Ejercicio 3: Extracción por posición
#11

$tlf = "+34-600111222"
$tlf.Substring(0,3)

#12
$codigo = "2024-FACTURA-SEP"
$codigo.Substring(0,4)

#13
$idEmpleado = "E55421"
$idEmpleado.Substring(1)

#14
$fichero = "informe.pdf"
 $fichero.Substring($fichero.Length - 3 )

#15
$numero="7"
$numero.PadLeft(3,'0')

#Ejercicio 4: Troceado (Split) y arrays
#16

$email = "pepe.garcia@empresa.com"
$email=$email.Split("@")
$email[0]

# 17
$email = "pepe.garcia@empresa.com"
$email=$email.Split("@")
$email[1]

# 18
$path = "C:\Users\Admin\Downloads\instaler.msi"
$path = $path.split("\")
$path[4]

# 19
$path = "D:\Datos\Backups"
$path= $path.split("\")
Write-Host $path[0]

# 20
$linea = "Juan;Marketing;Madrid"
$linea= $linea.Split(";")
Write-Host $linea[1]

# Ejercicio 5: Aplicaciones prácticas

# 21
$u="AMD_Lopez"
Write-Host $u.StartsWith("AMD")

# 22
$nombre = "JAVIER"
$salida=$nombre.Substring(0,1) + $nombre.Substring(1).ToLower()
write-host $salida

# 23
$dn = "CN=Beatriz,OU=Ventas,DC=dominio,DC=local"
$salida= $dn.split("=").Split(",")
Write-Host $salida[1]

# 24

$n="Fernando"
$a ="Alonso"

$salida=$n.Substring(0,1) +"."+ $a.Substring(0,1) + "."
Write-Host $salida

# 25

$euDate = "31-12-2023"
$salida= $euDate.Split("-")
$salida=$salida[2] + $salida[1] + $salida[0]
$salida.Replace(" ","")