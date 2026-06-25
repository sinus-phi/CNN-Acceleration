//==============================================================
//Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2025.2 (64-bit)
//Tool Version Limit: 2025.11
//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
//
//==============================================================
`ifndef HLS_SOBEL_ENV__SV                                                                                   
    `define HLS_SOBEL_ENV__SV                                                                               
                                                                                                                    
    class axi_latency_gmem0 extends axi_latency;
        rand int    wr_latency;
        rand int    rd_latency;
        `uvm_object_utils_begin(axi_latency_gmem0)
        `uvm_object_utils_end
        function new ( string name = "axi_latency_gmem0" );
            super.new(name);
        endfunction
        virtual function int get_wr_lat();
            int delay;
            void'(std::randomize(delay) with { delay == 64;});
            wr_latency = delay;
            return wr_latency;
        endfunction
        virtual function int get_rd_lat();
            int delay;
            void'(std::randomize(delay) with { delay == 64;});
            rd_latency = delay;
            return rd_latency;
        endfunction
    endclass

    class axi_latency_gmem1 extends axi_latency;
        rand int    wr_latency;
        rand int    rd_latency;
        `uvm_object_utils_begin(axi_latency_gmem1)
        `uvm_object_utils_end
        function new ( string name = "axi_latency_gmem1" );
            super.new(name);
        endfunction
        virtual function int get_wr_lat();
            int delay;
            void'(std::randomize(delay) with { delay == 64;});
            wr_latency = delay;
            return wr_latency;
        endfunction
        virtual function int get_rd_lat();
            int delay;
            void'(std::randomize(delay) with { delay == 64;});
            rd_latency = delay;
            return rd_latency;
        endfunction
    endclass

    class axi_latency_control extends axi_latency;
        rand int    wctrl_latency;
        rand int    wdata_latency;
        rand int    wbrsp_latency;
        rand int    rctrl_latency;
        rand int    rdata_latency;
        `uvm_object_utils_begin(axi_latency_control)
        `uvm_object_utils_end
        function new ( string name = "axi_latency_control" );
            super.new(name);
        endfunction
        virtual function int get_wctrl_lat();
            int delay;
            void'(std::randomize(delay) with {
				delay dist {0:=8, 0:=1, 256:=1, [0:256]:/2};
				delay inside {[0:256]};
				});
            wctrl_latency = delay;
            return wctrl_latency;
        endfunction
        virtual function int get_wdata_lat();
            int delay;
            void'(std::randomize(delay) with {
				delay dist {0:=8, 0:=1, 256:=1, [0:256]:/2};
				delay inside {[0:256]};
				});
            wdata_latency = delay;
            return wdata_latency;
        endfunction
        virtual function int get_wbrsp_lat();
            int delay;
            void'(std::randomize(delay) with {
				delay dist {0:=8, 0:=1, 256:=1, [0:256]:/2};
				delay inside {[0:256]};
				});
            wbrsp_latency = delay;
            return wbrsp_latency;
        endfunction
        virtual function int get_rctrl_lat();
            int delay;
            void'(std::randomize(delay) with {
				delay dist {0:=8, 0:=1, 256:=1, [0:256]:/2};
				delay inside {[0:256]};
				});
            rctrl_latency = delay;
            return rctrl_latency;
        endfunction
        virtual function int get_rdata_lat();
            int delay;
            void'(std::randomize(delay) with {
				delay dist {0:=8, 0:=1, 256:=1, [0:256]:/2};
				delay inside {[0:256]};
				});
            rdata_latency = delay;
            return rdata_latency;
        endfunction
    endclass

                                                                                                                    
    class hls_sobel_env extends uvm_env;                                                                          
                                                                                                                    
        axi_latency_gmem0    lat_gmem0;
        axi_latency_gmem1    lat_gmem1;
        axi_latency_control    lat_control;
        hls_sobel_virtual_sequencer hls_sobel_virtual_sqr;                                                      
        hls_sobel_config hls_sobel_cfg;                                                                         
                                                                                                                    
        axi_pkg::axi_env#(64,4,8,3,1) axi_master_gmem0;
        axi_pkg::axi_env#(64,4,8,3,1) axi_master_gmem1;
        axi_pkg::axi_env#(6,4,4,3,1) axi_lite_control;
                                                                                                                    
        hls_sobel_reference_model   refm;                                                                         
                                                                                                                    
        hls_sobel_subsystem_monitor subsys_mon;                                                                   
                                                                                                                    
        `uvm_component_utils_begin(hls_sobel_env)                                                                 
        `uvm_field_object (refm, UVM_DEFAULT | UVM_REFERENCE)                                                       
        `uvm_field_object (hls_sobel_virtual_sqr, UVM_DEFAULT | UVM_REFERENCE)                                    
        `uvm_field_object (hls_sobel_cfg        , UVM_DEFAULT)                                                    
        `uvm_component_utils_end                                                                                    
                                                                                                                    
        function new (string name = "hls_sobel_env", uvm_component parent = null);                              
            super.new(name, parent);                                                                                
        endfunction                                                                                                 
                                                                                                                    
        extern virtual function void build_phase(uvm_phase phase);                                                  
        extern virtual function void connect_phase(uvm_phase phase);                                                
        extern virtual task          run_phase(uvm_phase phase);                                                    
                                                                                                                    
    endclass                                                                                                        
                                                                                                                    
    function void hls_sobel_env::build_phase(uvm_phase phase);                                                    
        super.build_phase(phase);                                                                                   
        hls_sobel_cfg = hls_sobel_config::type_id::create("hls_sobel_cfg", this);                           
                                                                                                                    

        hls_sobel_cfg.gmem0_cfg.set_default();
        hls_sobel_cfg.gmem0_cfg.drv_type = axi_pkg::SLAVE;
        hls_sobel_cfg.gmem0_cfg.reset_level = axi_pkg::RESET_LEVEL_LOW;
        lat_gmem0 = axi_latency_gmem0::type_id::create("lat_gmem0", this);
        hls_sobel_cfg.gmem0_cfg.clatency = lat_gmem0;
        hls_sobel_cfg.gmem0_cfg.write_latency_mode = TRANSACTION_FIRST;
        hls_sobel_cfg.gmem0_cfg.read_latency_mode = TRANSACTION_FIRST;
        uvm_config_db#(axi_pkg::axi_cfg)::set(this, "axi_master_gmem0*", "cfg", hls_sobel_cfg.gmem0_cfg);
        axi_master_gmem0 = axi_pkg::axi_env#(64,4,8,3,1)::type_id::create("axi_master_gmem0", this);

        hls_sobel_cfg.gmem1_cfg.set_default();
        hls_sobel_cfg.gmem1_cfg.drv_type = axi_pkg::SLAVE;
        hls_sobel_cfg.gmem1_cfg.reset_level = axi_pkg::RESET_LEVEL_LOW;
        lat_gmem1 = axi_latency_gmem1::type_id::create("lat_gmem1", this);
        hls_sobel_cfg.gmem1_cfg.clatency = lat_gmem1;
        hls_sobel_cfg.gmem1_cfg.write_latency_mode = TRANSACTION_FIRST;
        hls_sobel_cfg.gmem1_cfg.read_latency_mode = TRANSACTION_FIRST;
        uvm_config_db#(axi_pkg::axi_cfg)::set(this, "axi_master_gmem1*", "cfg", hls_sobel_cfg.gmem1_cfg);
        axi_master_gmem1 = axi_pkg::axi_env#(64,4,8,3,1)::type_id::create("axi_master_gmem1", this);

        hls_sobel_cfg.control_cfg.set_default();
        hls_sobel_cfg.control_cfg.drv_type = axi_pkg::MASTER;
        hls_sobel_cfg.control_cfg.reset_level = axi_pkg::RESET_LEVEL_LOW;
        lat_control = axi_latency_control::type_id::create("lat_control", this);
        hls_sobel_cfg.control_cfg.clatency = lat_control;
        uvm_config_db#(axi_pkg::axi_cfg)::set(this, "axi_lite_control*", "cfg", hls_sobel_cfg.control_cfg);
        axi_lite_control = axi_pkg::axi_env#(6,4,4,3,1)::type_id::create("axi_lite_control", this);



        refm = hls_sobel_reference_model::type_id::create("refm", this);


        uvm_config_db#(hls_sobel_reference_model)::set(this, "*", "refm", refm);


        `uvm_info(this.get_full_name(), "set reference model by uvm_config_db", UVM_LOW)


        subsys_mon = hls_sobel_subsystem_monitor::type_id::create("subsys_mon", this);


        hls_sobel_virtual_sqr = hls_sobel_virtual_sequencer::type_id::create("hls_sobel_virtual_sqr", this);
        `uvm_info(this.get_full_name(), "build_phase done", UVM_LOW)
    endfunction


    function void hls_sobel_env::connect_phase(uvm_phase phase);
        super.connect_phase(phase);


        if(hls_sobel_cfg.gmem0_cfg.drv_type==axi_pkg::MASTER ||hls_sobel_cfg.gmem0_cfg.drv_type==axi_pkg::SLAVE)
            hls_sobel_virtual_sqr.gmem0_sqr = axi_master_gmem0.vsqr;
        axi_master_gmem0.item_wtr_port.connect(subsys_mon.gmem0_wtr_imp);
        axi_master_gmem0.item_rtr_port.connect(subsys_mon.gmem0_rtr_imp);
        uvm_callbacks#(axi_pkg::axi_state, axi_pkg::axi_state_cbs)::add(axi_master_gmem0.state, refm.axi_memaccess_cb_gmem0);
        if(hls_sobel_cfg.gmem1_cfg.drv_type==axi_pkg::MASTER ||hls_sobel_cfg.gmem1_cfg.drv_type==axi_pkg::SLAVE)
            hls_sobel_virtual_sqr.gmem1_sqr = axi_master_gmem1.vsqr;
        axi_master_gmem1.item_wtr_port.connect(subsys_mon.gmem1_wtr_imp);
        axi_master_gmem1.item_rtr_port.connect(subsys_mon.gmem1_rtr_imp);
        uvm_callbacks#(axi_pkg::axi_state, axi_pkg::axi_state_cbs)::add(axi_master_gmem1.state, refm.axi_memaccess_cb_gmem1);
        if(hls_sobel_cfg.control_cfg.drv_type==axi_pkg::MASTER ||hls_sobel_cfg.control_cfg.drv_type==axi_pkg::SLAVE)
            hls_sobel_virtual_sqr.control_sqr = axi_lite_control.vsqr;
        axi_lite_control.item_wtr_port.connect(subsys_mon.control_wtr_imp);
        axi_lite_control.item_rtr_port.connect(subsys_mon.control_rtr_imp);
        refm.hls_sobel_cfg = hls_sobel_cfg;
        `uvm_info(this.get_full_name(), "connect phase done", UVM_LOW)
    endfunction


    task hls_sobel_env::run_phase(uvm_phase phase);
        `uvm_info(this.get_full_name(), "hls_sobel_env is running", UVM_LOW)
    endtask


`endif
