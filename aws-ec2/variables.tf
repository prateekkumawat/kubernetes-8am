variable "region" {
  type = string 
  default = "ap-south-1"
}

variable "tags" {
  type = object({
     enviornment = string
     project     = string 
     ManageTeam  = string
     owned       = string 
     cost_allocation = string
  })
  default = { 
      enviornment  = "stage"
      project      = "myca"
      ManageTeam   = "devops"
      owned        = "client1"
      cost_allocation = "myca-client"
    }
}

variable "keypair_create" {
  type = bool
  default = true
}

variable "keypair_details" {
  type = list(object({
     name = string
  }))
  default = [  
  {
     name = "server1"
  },
  {
    name = "server2"
  }
 ]
}

variable "security_group_details"{
  type = list(object({
     name = string
     description = string
     vpc_id = string
  }))
  default = [  
  {
     name = "sg1"
     description = "security group for server1"
     vpc_id = "vpc-09d487f6545ed7355"
  },
  {
    name = "sg2"
    description = "security group for server2"
    vpc_id = "vpc-09d487f6545ed7355"
  }
 ]
}


variable "security_group_rule_details"{
  type = list(object({
     name = string
     security_group_id = string
     type = string
     from_port = number
     to_port = number
     protocol = string
     cidr_blocks = list(string)
  }))
  default = [  
  {
     name = "sg1-rule1"
     security_group_id = "sg1"
     type = "ingress"
     from_port = 22
     to_port = 22
     protocol = "tcp"
     cidr_blocks = ["0.0.0.0/0"]
  },    
  {
    name = "sg1-rule2"
    security_group_id = "sg1"
    type = "egress"
    from_port = 0
    to_port = 0
    protocol = -1
    cidr_blocks = ["0.0.0.0/0"]
   },
   {
     name = "sg2-rule1"
     security_group_id = "sg2"
     type = "ingress"
     from_port = 22
     to_port = 22
     protocol = "tcp"
     cidr_blocks = ["0.0.0.0/0"]
  },    
  {
    name = "sg2-rule2"
    security_group_id = "sg2"
    type = "egress"
    from_port = 0
    to_port = 0
    protocol = -1
    cidr_blocks = ["0.0.0.0/0"]
  }
  ]
}

variable "instance_details" {
    type = list(object({
         name = string
         ami = string
         instance_type = string
         key_name = string
         subnet_id = string
         vpc_security_group_ids = list(string)
         volume_size = optional(number, 8)
         volume_type = optional(string, "gp2")
    }))
    default = [  
    {
         name = "server1"
         ami = "ami-0717b6e82876e98bf"
         instance_type = "t2.micro"
         key_name = "server1"
         subnet_id = "subnet-02a79dcc421aa0d4a"
         vpc_security_group_ids = ["sg1"]
    },
    {
        name = "server2"
        ami = "ami-0717b6e82876e98bf"
        instance_type = "t2.micro"
        key_name = "server2"
        subnet_id = "subnet-02a79dcc421aa0d4a"
        vpc_security_group_ids = ["sg2"]
     }
    ]
}