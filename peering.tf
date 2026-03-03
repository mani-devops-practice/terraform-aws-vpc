resource "aws_vpc_peering_connection" "main" {
  count = var.is_peering_required ? 1 : 0

  # Requestor details
  vpc_id        = aws_vpc.main.id

  # Acceptor VPC details
  peer_vpc_id   = data.aws_vpc.default.id

  accepter {
    allow_remote_vpc_dns_resolution = true
  }

  requester {
    allow_remote_vpc_dns_resolution = true
  }
  auto_accept = true

  tags = merge(
        local.common_tags,
        {
            Name = "${var.project}-${var.environment}-peering"
        },
        var.peering_tags
  )
}

# Add route to public subnets for vpc peering connection
resource "aws_route" "peer_to_public" {
  count = var.is_peering_required ? 1 : 0
  route_table_id         = aws_route_table.public.id
  destination_cidr_block = data.aws_vpc.default.cidr_block
  vpc_peering_connection_id = aws_vpc_peering_connection.main[0].id
}

# Add route to private subnets for vpc peering connection
resource "aws_route" "peer_to_private" {
    count = var.is_peering_required ? 1 : 0
    route_table_id         = aws_route_table.private.id 
    destination_cidr_block = data.aws_vpc.default.cidr_block
    vpc_peering_connection_id = aws_vpc_peering_connection.main[0].id
}

# Add route to database subnets for vpc peering connection
resource "aws_route" "peer_to_database" {
    count = var.is_peering_required ? 1 : 0
    route_table_id         = aws_route_table.database.id
    destination_cidr_block = data.aws_vpc.default.cidr_block
    vpc_peering_connection_id = aws_vpc_peering_connection.main[0].id       
}


# Add route table entry from acceptor VPC to requestor VPC
resource "aws_route" "default_peer" {
  count = var.is_peering_required ? 1 : 0
  route_table_id         = data.aws_route_table.main.id
  destination_cidr_block = aws_vpc.main.cidr_block
  vpc_peering_connection_id = aws_vpc_peering_connection.main[0].id
}