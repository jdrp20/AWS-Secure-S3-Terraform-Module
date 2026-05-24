variable "create_bucket" {
  description = "Define si el recurso S3 debe ser creado. Útil para habilitar/deshabilitar por entornos."
  type        = bool
  default     = true
}

variable "bucket_name" {
  description = "Nombre base del bucket S3."
  type        = string
}

variable "environment" {
  description = "Entorno de despliegue (ej. dev, qa, prod)."
  type        = string
}

variable "kms_master_key_id" {
  description = "(Opcional) ARN de la llave KMS. Si no se provee, se usará cifrado AES256 por defecto."
  type        = string
  default     = null
}

variable "tags" {
  description = "Mapa de etiquetas adicionales a fusionar con las etiquetas por defecto."
  type        = map(string)
  default     = {}
}
