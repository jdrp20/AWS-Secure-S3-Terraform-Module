# Este bloque invoca el módulo reutilizable que creamos en la carpeta s3-bucket.
module "secure_s3_bucket" {
  source        = "./modules/s3-bucket"
  create_bucket = true
  bucket_name   = "davivienda-platform-data"
  environment   = "dev"

  # Al no declarar explícitamente la variable 'kms_master_key_id' aquí, 
  # el módulo aplicará su lógica por defecto y forzará el cifrado AES256 automáticamente.

  # kms_master_key_id = "arn:aws:kms:us-east-1:123456789012:key/1234abcd-12ab-34cd-56ef-1234567890ab"  

  # 'tags' permite agregar etiquetas organizacionales adicionales a los recursos creados.
  tags = {
    Owner       = "DataTeam"
    CostCenter  = "12345"
    Application = "Analytics"
  }
}