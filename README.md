### Nombre: Isabella Huila Cerón
### Código: A00394751

## Comandos utilizados

Estos fueron los comandos principales que usé para realizar el despliegue:

1. **Autenticación en Azure**

   ```bash
   az login
   ```

   Con este comando iniciamos sesión en nuestra cuenta de Azure para que Terraform pueda conectarse con la suscripción.

2. **Inicializar Terraform**

   ```bash
   terraform init
   ```

   Descarga los proveedores necesarios (en este caso `azurerm`) y prepara el entorno para trabajar.

3. **Planear la infraestructura**

   ```bash
   terraform plan
   ```

   Muestra qué recursos se van a crear en Azure antes de aplicarlos, permitiendo verificar la configuración.

4. **Aplicar cambios**

   ```bash
   terraform apply
   ```

   Crea los recursos definidos en los archivos `.tf`.


---

## Archivos principales

###  `main.tf`

Contiene la definición de todos los recursos de Azure:

* **Provider**: configuración de `azurerm` con el `subscription_id`.
* **Resource Group**: agrupa todos los recursos creados.
* **Virtual Network y Subnet**: definen la red y subred donde estará la VM.
* **Public IP**: dirección IP pública estática para acceder a la máquina.
* **Network Security Group (NSG)**: reglas de seguridad, en este caso permite acceso SSH en el puerto 22.
* **Network Interface**: interfaz de red para la VM.
* **Linux Virtual Machine**: crea la máquina virtual con Ubuntu 22.04 LTS.

###  `variables.tf`

Define las variables utilizadas en la infraestructura:

* `prefix`: prefijo de los recursos.
* `location`: región de Azure donde se crean los recursos.
* `admin_username`: usuario administrador de la VM.
* `admin_password`: contraseña de la VM.

###  `outputs.tf`

Muestra información útil al final del despliegue:

* Nombre de la VM.
* Nombre del resource group.
* Dirección IP pública de la VM.

---

## Envidencia 

### Máquina en azure

![alt text](image-3.png)
![alt text](image.png)

## Acceso a la VM

Una vez aplicada la configuración, Terraform muestra la **IP pública** en los outputs.
Para conectarse a la máquina:

```bash
ssh usuario@<ip_publica>
```


### Conectarse por user y password

![alt text](image-2.png)



