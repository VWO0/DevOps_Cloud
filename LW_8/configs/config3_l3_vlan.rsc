/system identity set name=LW8-L3-VLAN
/ip dhcp-client add interface=ether1 disabled=no
/interface bridge add name=br-l3 protocol-mode=none vlan-filtering=yes
/interface bridge port add bridge=br-l3 interface=ether2 pvid=10 hw=no
/interface bridge port add bridge=br-l3 interface=ether3 pvid=20 hw=no
/interface bridge vlan add bridge=br-l3 vlan-ids=10 tagged=br-l3 untagged=ether2
/interface bridge vlan add bridge=br-l3 vlan-ids=20 tagged=br-l3 untagged=ether3
/interface vlan add name=vlan10 interface=br-l3 vlan-id=10
/interface vlan add name=vlan20 interface=br-l3 vlan-id=20
/ip address add address=192.168.10.1/24 interface=vlan10
/ip address add address=192.168.20.1/24 interface=vlan20
