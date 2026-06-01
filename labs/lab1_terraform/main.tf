# ==============================================================================
# LABORATOIRE 1 : Terraform Infrastructure-as-Code (IaC)
# Objectif : Déployer un réseau VPC hautement disponible avec 2 sous-réseaux
# ==============================================================================

terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

# 1. Création du VPC (Réseau Virtuel Isolé)
resource "aws_vpc" "main_vpc" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name        = "Comptia-CloudPlus-VPC"
    Environment = "Bootcamp-Lab"
  }
}

# 2. Création d'une Passerelle Internet (Internet Gateway)
# Permet au trafic du VPC d'aller sur l'Internet public.
resource "aws_internet_gateway" "gw" {
  vpc_id = aws_vpc.main_vpc.id

  tags = {
    Name = "Main-Gateway"
  }
}

# 3. Création d'un Sous-Réseau Public (Zone A)
# Héberge généralement les serveurs web ou répartiteurs de charge.
resource "aws_subnet" "public_subnet_a" {
  vpc_id                  = aws_vpc.main_vpc.id
  cidr_block              = "10.0.1.0/24"
  availability_zone       = "us-east-1a"
  map_public_ip_on_launch = true # Attribue automatiquement une IP publique

  tags = {
    Name = "Public-Subnet-1A"
  }
}

# 4. Création d'un Sous-Réseau Privé (Zone B)
# Héberge les bases de données et back-ends (pas d'IP publique directe).
resource "aws_subnet" "private_subnet_b" {
  vpc_id            = aws_vpc.main_vpc.id
  cidr_block        = "10.0.2.0/24"
  availability_zone = "us-east-1b"

  tags = {
    Name = "Private-Subnet-1B"
  }
}

# 5. Table de Routage pour le Sous-Réseau Public
resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.main_vpc.id

  # Redirige tout le trafic externe (0.0.0.0/0) vers la passerelle internet
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.gw.id
  }

  tags = {
    Name = "Public-Route-Table"
  }
}

# 6. Liaison de la table de routage au sous-réseau public
resource "aws_route_table_association" "public_assoc" {
  subnet_id      = aws_subnet.public_subnet_a.id
  route_table_id = aws_route_table.public_rt.id
}
