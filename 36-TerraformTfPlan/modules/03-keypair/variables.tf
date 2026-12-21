
variable "key_pairs" {
  description = "AWS Key Pair configurations"

  type = map(object({
    key_name = string
  }))
}
