`timescale 1ns/1ps
module tb;
  reg clk=0, rst_n=0; reg [7:0] tin=8'h73;
  wire phi1,phi1b,phit,phitb,phi2,phi2b,cs,csb,sv; wire [7:0] t,tb_;
  capsense_digital dut(clk,rst_n,tin,phi1,phi1b,phit,phitb,phi2,phi2b,cs,csb,sv,t,tb_);
  always #500 clk=~clk;
  integer err=0, c, f, checks=0; integer csw;
  task chk(input got, input exp, input [8*8:1] n); begin checks=checks+1; if (got!==exp) begin err=err+1; $display("FAIL %0s frame %0d count %0d got %b exp %b",n,f,c,got,exp); end end endtask
  initial begin
    if ($test$plusargs("vcd")) begin $dumpfile("tb.vcd"); $dumpvars(0,tb); end
    f=-1;c=-1; #1300; // held in reset
    chk(phi1,0,"phi1");chk(phi1b,1,"phi1b");chk(phit,0,"phit");chk(phitb,1,"phitb");chk(phi2,0,"phi2");chk(phi2b,1,"phi2b");chk(cs,0,"cs");chk(csb,1,"csb");
    @(negedge clk) rst_n=1;
    for (f=0;f<4;f=f+1) for (c=0;c<100;c=c+1) begin
      @(posedge clk); #50; if (c==50) tin = tin ^ (8'h1<<f);
      #10;
      chk(phi1, c<=40,"phi1"); chk(phi1b,!(c<=40),"phi1b");
      chk(phit, c>=45&&c<=89,"phit"); chk(phitb,!(c>=45&&c<=89),"phitb");
      chk(phi2, c>=46&&c<=89,"phi2"); chk(phi2b,!(c>=46&&c<=89),"phi2b");
      chk(sv, c==80,"sv"); chk(cs, c>=81&&c<=83,"cs"); chk(csb,!(c>=81&&c<=83),"csb");
      chk(&(t~^tin),1,"trim"); chk(&(tb_^tin),1,"trimb");
    end
    // reset in mid-frame
    #17333 rst_n=0; #20; f=9;c=0; chk(phi1,0,"phi1"); chk(phit,0,"phit"); chk(phi2,0,"phi2"); chk(cs,0,"cs");
    $display("RESULT checks=%0d errors=%0d %s",checks,err, err? "FAIL":"PASS"); $finish;
  end
endmodule
