locals {
  environments = ["DEV", "TEST", "PROD"]

  server_names = [
    for env in local.environments : lower(env)
  ]
}

