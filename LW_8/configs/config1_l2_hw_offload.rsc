/system identity set name=LW8-L2-HW
/ip dhcp-client add interface=ether1 disabled=no
/interface bridge add name=br-l2 protocol-mode=none vlan-filtering=yes
/interface bridge port add bridge=br-l2 interface=ether2 pvid=10 hw=yes
/interface bridge port add bridge=br-l2 interface=ether3 pvid=20 hw=yes
/interface bridge vlan add bridge=br-l2 vlan-ids=10 tagged=br-l2 untagged=ether2
/interface bridge vlan add bridge=br-l2 vlan-ids=20 tagged=br-l2 untagged=ether3
