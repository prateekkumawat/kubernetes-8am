resource "tls_private_key" "this" {
   algorithm = "RSA"
   rsa_bits  = 4096 
}

resource "aws_key_pair" "this" {
  for_each = var.keypair_create ? { for k in var.keypair_details : k.name => k } : {}

  key_name   = each.value.name
  public_key = tls_private_key.this.public_key_openssh
  tags       = merge({ "Name" = each.key }, var.tags)
}

resource "local_file" "this" {
  for_each = var.keypair_create ? { for k in var.keypair_details : k.name => k } : {}

  content  = tls_private_key.this.private_key_pem
  filename = "keys/${each.value.name}.pem"
}

resource "aws_security_group" "this" {
  for_each = { for k in var.security_group_details : k.name => k }

  name        = each.value.name
  description = each.value.description
  vpc_id      = each.value.vpc_id
  tags        = merge({ "Name" = each.key }, var.tags)
}

resource "aws_security_group_rule" "this" {
  for_each = { for k in var.security_group_rule_details : k.name => k }

  type              = each.value.type
  security_group_id = aws_security_group.this[each.value.security_group_id].id
  from_port         = each.value.from_port
  to_port           = each.value.to_port
  protocol          = each.value.protocol
  cidr_blocks       = each.value.cidr_blocks
}

resource "aws_instance" "this" {
  for_each = { for k in var.instance_details : k.name => k }

  ami                    = each.value.ami
  instance_type          = each.value.instance_type
  key_name               = aws_key_pair.this[each.value.key_name].key_name
  vpc_security_group_ids = [for sg in each.value.vpc_security_group_ids : aws_security_group.this[sg].id]
  subnet_id              = each.value.subnet_id
  tags                   = merge({ "Name" = each.key }, var.tags)
}