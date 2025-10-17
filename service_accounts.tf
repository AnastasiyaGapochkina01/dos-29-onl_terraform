resource "yandex_iam_service_account" "sa-tf" {
  name = "sa-tf"
  description = "service account to tfstate bucket"
}

resource "yandex_resourcemanager_folder_iam_member" "sa-tf-editor" {
  folder_id = "b1gdge57rslfb323otnm"
  role = "storage.admin"
  member = "serviceAccount:${yandex_iam_service_account.sa-tf.id}"
}

resource "yandex_iam_service_account_static_access_key" "sa-static-key" {
  service_account_id = yandex_iam_service_account.sa-tf.id
  description = "static access key for sa-tf"
}
