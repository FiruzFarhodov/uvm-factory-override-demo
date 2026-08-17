`include "uvm_macros.svh"
import uvm_pkg::*;

class test_dummy extends uvm_sequence_item; 
  bit val1 = 1;
    
  `uvm_object_utils_begin(test_dummy);
  `uvm_field_int(val1);
  `uvm_object_utils_end
  
  function new(string name = "test_dummy");
    super.new(name);
  endfunction
endclass
  
class test_dummy2 extends test_dummy;
  bit val2 = 0;
    
  `uvm_object_utils_begin(test_dummy2);
  `uvm_field_int(val2);
  `uvm_object_utils_end
  
  function new(string name = "test_dummy2");
    super.new(name);
  endfunction
endclass
   
class reg_test extends uvm_test;
  `uvm_component_utils(reg_test)

  test_dummy t1;
  test_dummy t2;
  
  function new(string name = "reg_test", uvm_component parent);
    super.new(name,parent);
  endfunction
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    test_dummy::type_id::set_type_override(test_dummy2::get_type());
    t1 = test_dummy::type_id::create("obj_factory");
    t2 = new("obj_direct");
    
    `uvm_info(get_type_name(), $sformatf("Factory name: %s", t1.get_type_name()), UVM_LOW);
    `uvm_info(get_type_name(), $sformatf("Direct name:  %s", t2.get_type_name()), UVM_LOW);
  endfunction 
endclass

class reg_component extends uvm_component;
  `uvm_component_utils(reg_component)
  
  int counter;  
  function new(string name = "reg_component", uvm_component parent);
    super.new(name,parent);
  endfunction
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    
    if(!uvm_config_db#(int)::get(this,"","counter", counter)) begin
      counter = 5;
    end
    
    `uvm_info(get_type_name(), $sformatf("Counter Value: %0d", counter), UVM_LOW);
  endfunction
endclass

module tb_top;
  initial begin
    run_test("reg_test");
  end
endmodule
  
  /*
 UVM_INFO @ 0: reporter [RNTST] Running test reg_test...
UVM_INFO testbench.sv(49) @ 0: uvm_test_top [reg_test] Factory name: test_dummy2
UVM_INFO testbench.sv(50) @ 0: uvm_test_top [reg_test] Direct name:  test_dummy
UVM_INFO /apps/vcsmx/vcs/X-2025.06-SP1//etc/uvm-ieee/src/base/uvm_report_server.svh(902) @ 0: reporter [UVM/REPORT/SERVER] 
--- UVM Report Summary ---

** Report counts by severity
UVM_INFO :    4
UVM_WARNING :    0
UVM_ERROR :    0
UVM_FATAL :    0
** Report counts by id
[RNTST]     1
[UVM/RELNOTES]     1
[reg_test]     2
  */
  
