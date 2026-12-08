region = "us-east-1"

tags = {
  enviornment = "preprod"
  project     = "myca"
  ManageTeam  = "devops"
  owned       = "client2"
  cost_allocation = "myca-client2"
}

vpc_create = true
vpc_details = [
  {
      name = "hsit-pp-use1-vpc"
      cidr_block = "10.10.0.0/16"
      enable_dns_hostnames = true
      enable_dns_support = true
      instance_tenancy = "default"
    }
]
public_subnets_create = true
public_subnets_details = [
  {
      name = "hsit-pp-pub-az1-subnet1"
      vpc_id = "hsit-pp-use1-vpc"
      cidr_block = "10.10.1.0/24"
      map_public_ip_on_launch = true
      availability_zone = "us-east-1a"
  },
  {
      name = "hsit-pp-pub-az2-subnet2"
      vpc_id = "hsit-pp-use1-vpc"
      cidr_block = "10.10.2.0/24"
      map_public_ip_on_launch = true
      availability_zone = "us-east-1b"
  },
  {
      name = "hsit-pp-pub-az3-subnet3"
      vpc_id = "hsit-pp-use1-vpc"
      cidr_block = "10.10.3.0/24"
      map_public_ip_on_launch = true
      availability_zone = "us-east-1c"
  }     
]

private_subnets_create = true
private_subnets_details = [
    {
        name = "hsit-pp-priv-az1-subnet1"
        vpc_id = "hsit-pp-use1-vpc"
        cidr_block = "10.10.21.0/24"
        map_public_ip_on_launch = false   
        availability_zone = "us-east-1a"
    },
    {
        name = "hsit-pp-priv-az2-subnet2"
        vpc_id = "hsit-pp-use1-vpc"
        cidr_block = "10.10.22.0/24"
        map_public_ip_on_launch = false
        availability_zone = "us-east-1b"
    },
    {
        name = "hsit-pp-priv-az3-subnet3"
        vpc_id = "hsit-pp-use1-vpc"
        cidr_block = "10.10.23.0/24"
        map_public_ip_on_launch = false
        availability_zone = "us-east-1c"
    }
]

ds_subnets_create = true
ds_subnets_details = [  
    {
        name = "hsit-pp-ds-az1-subnet1"
        vpc_id = "hsit-pp-use1-vpc"
        cidr_block = "10.10.41.0/24"
        map_public_ip_on_launch = false
        availability_zone = "us-east-1a"
    },
    {
        name = "hsit-pp-ds-az2-subnet2"
        vpc_id = "hsit-pp-use1-vpc"
        cidr_block = "10.10.42.0/24"
        map_public_ip_on_launch = false 
        availability_zone = "us-east-1b"
    },
    {
        name = "hsit-pp-ds-az3-subnet3"
        vpc_id = "hsit-pp-use1-vpc"
        cidr_block = "10.10.43.0/24"
        map_public_ip_on_launch = false 
        availability_zone = "us-east-1c"
    }
]

internet_gateway_create = true
internet_gateway_details = [
    {
        name = "hsit-pp-use1-igw"
        vpc_id = "hsit-pp-use1-vpc"
    }
]

nat_eip_enable = true
nat_eip_details = [
    {
        name = "hsit-pp-use1-nat-eip"
        eip_allocation_id = "hsit-pp-use1-nat-eip"
    }
]

nat_gateway_enable = true
nat_gateway_details = [
    {
        name = "hsit-pp-use1-nat-gw"
        eip_allocation_id = "hsit-pp-use1-nat-eip"
        subnet_id = "hsit-pp-pub-az1-subnet1"
    }
]

route_tables = [
    {
      name       = "hsit-pp-use1-public"
      vpc_id     = "hsit-pp-use1-vpc"
      gateway_id = "hsit-pp-use1-igw"
    },
    {
      name       = "hsit-pp-use1-ds"
      vpc_id     = "hsit-pp-use1-vpc"
      nat_gateway_id = "hsit-pp-use1-nat-gw"
    },
    {
      name           = "hsit-pp-use1-private"
      vpc_id         = "hsit-pp-use1-vpc"
      nat_gateway_id = "hsit-pp-use1-nat-gw"
    }
  ]

subnet_assosiate = [{
    route_table_name = "hsit-pp-use1-public"
    subnet_id        = ["hsit-pp-pub-az1-subnet1", "hsit-pp-pub-az2-subnet2", "hsit-pp-pub-az3-subnet3"]
    },
    {
      route_table_name = "hsit-pp-use1-private"
      subnet_id        = ["hsit-pp-priv-az1-subnet1", "hsit-pp-priv-az2-subnet2", "hsit-pp-priv-az3-subnet3"]
    },
    {
      route_table_name = "hsit-pp-use1-ds"
      subnet_id        = ["hsit-pp-ds-az1-subnet1", "hsit-pp-ds-az2-subnet2", "hsit-pp-ds-az3-subnet3"]
    }
  ]