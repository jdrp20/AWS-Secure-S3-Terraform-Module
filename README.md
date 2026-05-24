# AWS Secure S3 Terraform Module

Módulo de Terraform estandarizado para la creación de Buckets S3 en AWS. Diseñado para que los desarrolladores aprovisionen almacenamiento de forma autónoma, garantizando las normativas de seguridad de la organización por defecto.

## Estructura del Repositorio

* **`.github/workflows/ci.yml`**: Pipeline de Integración Continua (CI) basado en GitHub Actions. Se ejecuta al abrir un Pull Request hacia `main`.
* **`modules/s3-bucket/`**: Contiene el código fuente del módulo reutilizable de Terraform con las políticas de seguridad embebidas.
* **`main.tf`**: Implementación de ejemplo que consume el módulo como dependencia y le inyecta las variables necesarias.
* **`providers.tf`**: Configuración requerida del proveedor de AWS para Terraform.

## 🚀 Características y Controles de Seguridad

El módulo aplica los siguientes controles mediante directivas estrictas:
1. **Bloqueo de Acceso Público:** Activado a nivel de cuenta/bucket mediante `aws_s3_bucket_public_access_block`.
2. **Versionamiento Inmutable:** Previene la pérdida de datos y facilita la recuperación ante sobreescrituras.
3. **Cifrado Dinámico Inteligente:** - Si el consumidor provee un ARN en la variable `kms_master_key_id`, el bucket se cifra con la llave KMS.
   - Si no se provee, el módulo realiza un fallback automático a cifrado nativo de AWS (`AES256`).

## 🛠️ Uso del Módulo

Puede consumirse apuntando al directorio del módulo. Soporta inyección de etiquetas personalizadas (`tags`) que se fusionarán con las etiquetas obligatorias.

```hcl
module "s3_bucket" {
  source      = "./modules/s3-bucket"
  
  create_bucket = true
  bucket_name   = "mi-aplicacion-core"
  environment   = "qa"
  
  tags = {
    Owner = "Equipo Backend"
  }
}
