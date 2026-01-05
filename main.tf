terraform {
  cloud {
    organization = "saldivar"

    workspaces {
      name = "your-workspace-name"
    }
  }
}
