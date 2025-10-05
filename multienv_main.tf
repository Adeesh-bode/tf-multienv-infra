module "dev-fx"{
    source = "./aws_module_templates"
    my_env = "dev"
    instance_type = "t2.micro"

}
module "stag-fx"{
    source = "./aws_module_templates"
    my_env = "stag"
    instance_type = "t2.micro"

}
module "prod-fx"{
    source = "./aws_module_templates"
    my_env = "prod"
    instance_type = "t2.micro"
    instance_count = 2

}