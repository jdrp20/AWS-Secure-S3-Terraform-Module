# Los 'outputs' exponen información del recurso creado para que otros módulos o archivos puedan usarla.

output "bucket_id" {
  description = "El nombre (ID) del bucket."
  # Usamos la función 'try' porque el bucket podría no crearse (si create_bucket es false).
  # Si el bucket se crea (índice [0]), devuelve su ID. Si falla o no existe, devuelve una cadena vacía "".
  value       = try(aws_s3_bucket.this[0].id, "")
}

output "bucket_arn" {
  description = "El ARN (Amazon Resource Name) del bucket, útil para configurar políticas de IAM."
  # Devuelve el ARN único del bucket en AWS, o vacío si no se creó.
  value       = try(aws_s3_bucket.this[0].arn, "")
}

output "bucket_regional_domain_name" {
  description = "El dominio regional del bucket."
  # Devuelve la URL interna de AWS para acceder al bucket en su región específica, o vacío si no existe.
  value       = try(aws_s3_bucket.this[0].bucket_regional_domain_name, "")
}
