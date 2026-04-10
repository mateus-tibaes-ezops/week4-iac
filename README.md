# Semana 4 - Infraestrutura como Código (IaC) com Terraform na AWS

Este projeto provisiona uma infraestrutura simples na AWS utilizando **Terraform**, seguindo a abordagem de **Infraestrutura como Código (IaC)**.

O objetivo é criar um ambiente reproduzível, sem depender de configurações manuais feitas pelo console da AWS.

## Visão Geral do Projeto

Esta infraestrutura cria:

- **1 instância EC2** para hospedar a aplicação
- **1 instância RDS** para o banco de dados
- **Security Groups** para controle de acesso
- **Backend S3** para armazenamento remoto do state do Terraform
- **Módulos** para melhor organização e reutilização
- **Variáveis** para tornar a infraestrutura flexível e reutilizável

## Objetivo

O principal objetivo deste projeto é demonstrar:

- Provisionamento de infraestrutura somente por código
- Reprodutibilidade do ambiente
- Eliminação de dependência do console da AWS
- Uso de boas práticas com Terraform, como:
  - variáveis
  - módulos
  - remote state

## Estrutura do Projeto

```bash
.
├── backend.tf
├── main.tf
├── outputs.tf
├── provider.tf
├── variables.tf
├── .gitignore
├── modules
│   ├── app
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   └── db
│       ├── main.tf
│       ├── variables.tf
│       └── outputs.tf
