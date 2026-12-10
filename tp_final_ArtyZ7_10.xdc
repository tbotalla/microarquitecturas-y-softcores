# Arty Z7 Pin Assignments
############################
# On-board led             #
############################
#set_property -dict { PACKAGE_PIN R14    IOSTANDARD LVCMOS33 } [get_ports { led_0[0] }]; #IO_L6N_T0_VREF_34 Sch=LED0
#set_property -dict { PACKAGE_PIN P14    IOSTANDARD LVCMOS33 } [get_ports { led_0[1] }]; #IO_L6P_T0_34 Sch=LED1
#set_property -dict { PACKAGE_PIN N16    IOSTANDARD LVCMOS33 } [get_ports { led_0[2] }]; #IO_L21N_T3_DQS_AD14N_35 Sch=LED2
#set_property -dict { PACKAGE_PIN M14    IOSTANDARD LVCMOS33 } [get_ports { led_0[3] }]; #IO_L23P_T3_35 Sch=LED3
set_property PACKAGE_PIN R14 [get_ports {LED_0[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {LED_0[0]}]
set_property PACKAGE_PIN P14 [get_ports {LED_0[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {LED_0[1]}]
set_property PACKAGE_PIN N16 [get_ports {LED_0[2]}]
set_property IOSTANDARD LVCMOS33 [get_ports {LED_0[2]}]
set_property PACKAGE_PIN M14 [get_ports {LED_0[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports {LED_0[3]}]


create_debug_core u_ila_0 ila
set_property ALL_PROBE_SAME_MU true [get_debug_cores u_ila_0]
set_property ALL_PROBE_SAME_MU_CNT 1 [get_debug_cores u_ila_0]
set_property C_ADV_TRIGGER false [get_debug_cores u_ila_0]
set_property C_DATA_DEPTH 1024 [get_debug_cores u_ila_0]
set_property C_EN_STRG_QUAL false [get_debug_cores u_ila_0]
set_property C_INPUT_PIPE_STAGES 0 [get_debug_cores u_ila_0]
set_property C_TRIGIN_EN false [get_debug_cores u_ila_0]
set_property C_TRIGOUT_EN false [get_debug_cores u_ila_0]
set_property port_width 1 [get_debug_ports u_ila_0/clk]
connect_debug_port u_ila_0/clk [get_nets [list system_i/processing_system7_0/inst/FCLK_CLK0]]
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe0]
set_property port_width 4 [get_debug_ports u_ila_0/probe0]
connect_debug_port u_ila_0/probe0 [get_nets [list {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/U_alu/result_o[0]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/U_alu/result_o[1]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/U_alu/result_o[2]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/U_alu/result_o[3]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe1]
set_property port_width 4 [get_debug_ports u_ila_0/probe1]
connect_debug_port u_ila_0/probe1 [get_nets [list {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/U_alu/dbg_led[0]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/U_alu/dbg_led[1]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/U_alu/dbg_led[2]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/U_alu/dbg_led[3]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe2]
set_property port_width 32 [get_debug_ports u_ila_0/probe2]
connect_debug_port u_ila_0/probe2 [get_nets [list {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg0[0]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg0[1]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg0[2]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg0[3]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg0[4]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg0[5]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg0[6]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg0[7]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg0[8]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg0[9]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg0[10]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg0[11]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg0[12]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg0[13]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg0[14]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg0[15]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg0[16]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg0[17]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg0[18]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg0[19]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg0[20]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg0[21]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg0[22]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg0[23]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg0[24]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg0[25]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg0[26]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg0[27]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg0[28]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg0[29]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg0[30]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg0[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe3]
set_property port_width 32 [get_debug_ports u_ila_0/probe3]
connect_debug_port u_ila_0/probe3 [get_nets [list {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg1[0]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg1[1]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg1[2]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg1[3]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg1[4]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg1[5]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg1[6]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg1[7]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg1[8]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg1[9]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg1[10]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg1[11]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg1[12]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg1[13]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg1[14]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg1[15]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg1[16]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg1[17]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg1[18]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg1[19]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg1[20]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg1[21]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg1[22]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg1[23]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg1[24]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg1[25]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg1[26]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg1[27]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg1[28]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg1[29]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg1[30]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg1[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe4]
set_property port_width 32 [get_debug_ports u_ila_0/probe4]
connect_debug_port u_ila_0/probe4 [get_nets [list {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg2[0]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg2[1]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg2[2]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg2[3]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg2[4]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg2[5]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg2[6]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg2[7]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg2[8]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg2[9]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg2[10]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg2[11]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg2[12]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg2[13]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg2[14]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg2[15]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg2[16]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg2[17]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg2[18]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg2[19]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg2[20]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg2[21]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg2[22]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg2[23]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg2[24]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg2[25]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg2[26]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg2[27]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg2[28]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg2[29]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg2[30]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg2[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe5]
set_property port_width 32 [get_debug_ports u_ila_0/probe5]
connect_debug_port u_ila_0/probe5 [get_nets [list {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg3[0]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg3[1]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg3[2]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg3[3]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg3[4]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg3[5]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg3[6]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg3[7]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg3[8]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg3[9]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg3[10]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg3[11]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg3[12]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg3[13]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg3[14]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg3[15]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg3[16]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg3[17]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg3[18]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg3[19]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg3[20]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg3[21]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg3[22]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg3[23]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg3[24]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg3[25]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg3[26]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg3[27]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg3[28]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg3[29]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg3[30]} {system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg3[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe6]
set_property port_width 1 [get_debug_ports u_ila_0/probe6]
connect_debug_port u_ila_0/probe6 [get_nets [list system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/U_alu/carry_o]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe7]
set_property port_width 1 [get_debug_ports u_ila_0/probe7]
connect_debug_port u_ila_0/probe7 [get_nets [list system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/U_alu/overflow_o]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe8]
set_property port_width 1 [get_debug_ports u_ila_0/probe8]
connect_debug_port u_ila_0/probe8 [get_nets [list system_i/alu_axi_0/inst/alu_axi_v1_0_S_AXI_inst/slv_reg_wren]]
set_property C_CLK_INPUT_FREQ_HZ 300000000 [get_debug_cores dbg_hub]
set_property C_ENABLE_CLK_DIVIDER false [get_debug_cores dbg_hub]
set_property C_USER_SCAN_CHAIN 1 [get_debug_cores dbg_hub]
connect_debug_port dbg_hub/clk [get_nets u_ila_0_FCLK_CLK0]
