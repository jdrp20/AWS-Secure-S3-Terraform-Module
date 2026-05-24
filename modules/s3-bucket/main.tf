# El bloque 'locals' permite definir variables internas al módulo que no pueden ser modificadas
# directamente por el usuario. Son ideales para establecer estándares obligatorios.
locals {
  default_tags = {
    Environment = var.environment
    ManagedBy   = "Terraform"
    Module      = "Secure-S3"
  }
}

# 1. Creación del recurso principal: El Bucket S3
resource "aws_s3_bucket" "this" {
  # 'count' actúa como un condicional IF. Si var.create_bucket es 'true' (1), crea el recurso.
  # Si es 'false' (0), Terraform ignora este recurso y no lo crea.
  count  = var.create_bucket ? 1 : 0
  
  # Construye el nombre del bucket concatenando el entorno y el nombre provisto.
  bucket = "${var.environment}-${var.bucket_name}"
  
  # La función 'merge' une nuestras etiquetas obligatorias (local.default_tags)
  # con cualquier etiqueta adicional que el usuario haya enviado (var.tags).
  tags = merge(local.default_tags, var.tags)
}

# 2. Control de Seguridad Obligatorio: Versionamiento [cite: 8, 9]
resource "aws_s3_bucket_versioning" "this" {
  count  = var.create_bucket ? 1 : 0
  
  # Referencia el ID del bucket creado arriba. Usamos [0] porque 'count' convierte
  # el recurso en una lista, incluso si solo hay un elemento.
  bucket = aws_s3_bucket.this[0].id
  
  # Impone el versionamiento habilitado sin darle la opción al usuario de apagarlo.
  versioning_configuration {
    status = "Enabled"
  }
}

# 3. Control de Seguridad Obligatorio: Cifrado en reposo [cite: 8, 10]
resource "aws_s3_bucket_server_side_encryption_configuration" "this" {
  count  = var.create_bucket ? 1 : 0
  bucket = aws_s3_bucket.this[0].id
  
  rule {
    apply_server_side_encryption_by_default {
      # Operador ternario: Evalúa si el usuario proporcionó una llave KMS (!= null).
      # Si sí la proporcionó, usa "aws:kms". Si no envió nada, usa "AES256" por defecto.
      sse_algorithm     = var.kms_master_key_id != null ? "aws:kms" : "AES256"
      
      # Asigna el ARN de la llave KMS si existe, de lo contrario pasa 'null' (y AWS lo ignora).
      kms_master_key_id = var.kms_master_key_id
    }
    # Habilita 'bucket_key' para reducir costos si se está usando KMS.
    bucket_key_enabled = var.kms_master_key_id != null ? true : false
  }
}

# 4. Control de Seguridad Obligatorio: Bloqueo de Acceso Público (BPA) [cite: 8, 9]
resource "aws_s3_bucket_public_access_block" "this" {
  count                   = var.create_bucket ? 1 : 0
  bucket                  = aws_s3_bucket.this[0].id
  
  # Estas cuatro directivas en 'true' garantizan que el bucket no pueda hacerse público
  # bajo ninguna circunstancia, cumpliendo con el requerimiento de seguridad.
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}
