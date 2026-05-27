rg_map = {

  rg1 = {
    name     = "mirza1"
    location = "eastus"

  }
}
v_net = {
  v_net2 = {
    name          = "vnet_javed1"
    address_space = ["10.0.0.0/16"]
    rg_key        = "rg1"

  }

}
subnet = {
    subnet1={
    name ="sub_tokiyo1"
    address_prefixes= ["10.0.1.0/24"]
    rg_key="rg1"
    virtual_network_name="vnet_javed1"

    }
}
