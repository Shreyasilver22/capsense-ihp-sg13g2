`timescale 1ns/1ps
// 1.2 V digital block of the IHP SG13G2 port.
//  * capsense_phase_gen is the ORIGINAL, unmodified MOD-100 phase generator.
//  * cm_sample replaces the 60-transistor shift-register/SR-latch of the SCL
//    core (M339-M408): it is high for counts 81..83, i.e. it opens one clock after the
//    original (count 80) and stays open 3 clocks (2.5 in the original).
//  * every signal crossing to 3.3 V leaves as a true/complement pair for the
//    cross-coupled level shifters in the analog core.
module capsense_digital (
    input  wire       clk_1mhz, rst_n,
    input  wire [7:0] trim_in,
    output wire       phi1, phi1b, phit, phitb, phi2, phi2b,
    output reg        cm_sample,
    output wire       cm_sampleb,
    output wire       sample_valid,
    output wire [7:0] trim, trimb
);
    capsense_phase_gen u_pg (
        .clk_1mhz(clk_1mhz), .rst_n(rst_n),
        .phi1(phi1), .phit(phit), .phi2(phi2),
        .phi1b(phi1b), .phitb(phitb), .phi2b(phi2b),
        .sample_valid(sample_valid));

    // sample_valid is high during count 80 only; delay and stretch to 81..83.
    reg [1:0] sv_d;
    always @(posedge clk_1mhz or negedge rst_n)
        if (!rst_n) begin
            sv_d      <= 2'b00;
            cm_sample <= 1'b0;
        end else begin
            sv_d      <= {sv_d[0], sample_valid};
            cm_sample <= sample_valid | (|sv_d);
        end
    assign cm_sampleb = ~cm_sample;

    assign trim  = trim_in;
    assign trimb = ~trim_in;
endmodule
