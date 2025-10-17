resource "yandex_storage_bucket" "tf-states" {
  access_key = yandex_iam_service_account_static_access_key.sa-static-key.access_key
  secret_key = yandex_iam_service_account_static_access_key.sa-static-key.secret_key
  bucket = "tf-state-1760552811"
  versioning {
    enabled = true
  }
}
