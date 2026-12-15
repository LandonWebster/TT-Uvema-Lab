/*
 * Uvema lab chip (Imperial Lightning): analog compute-in-memory test tile.
 * Black box: the layout is in gds/tt_um_imrali_uvema.gds.
 */
`default_nettype none
module tt_um_imrali_uvema (
    input  wire       VGND,
    input  wire       VDPWR,
    input  wire [7:0] ui_in,
    output wire [7:0] uo_out,
    input  wire [7:0] uio_in,
    output wire [7:0] uio_out,
    output wire [7:0] uio_oe,
    inout  wire [7:0] ua,
    input  wire       ena,
    input  wire       clk,
    input  wire       rst_n
);
endmodule
