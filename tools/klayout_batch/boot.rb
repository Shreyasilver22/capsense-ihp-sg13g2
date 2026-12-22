# Registers KLayout's DRC and LVS languages in the Qt-less runner, then runs $kl_script.
d = File.dirname(__FILE__); $LOAD_PATH.unshift(d)
%w(_drc_patch _drc_complex_ops _drc_cop_integration _drc_tags _drc_source _drc_layer _drc_netter _drc_engine).each { |f| load File.join(d, f + ".rb") }
%w(_lvs_netter _lvs_engine).each { |f| load File.join(d, f + ".rb") }
load File.join(d, "drc_interp.rb"); load File.join(d, "lvs_interp.rb")
RBA::Macro::new($kl_script).run
