
module adc_mux # (parameter SSCNT = 1)
(
    input clk,
    
    input[SSCNT-1:0] slave_select,
    input            spi_sclk,
    input            spi_mosi,
    output reg       spi_miso,

    output  adc0_csn_conv,
    output  adc0_spi_sclk,
    output  adc0_spi_mosi,
    input   adc0_spi_miso,

    output  adc1_csn_conv,
    output  adc1_spi_sclk,
    output  adc1_spi_mosi,
    input   adc1_spi_miso,

    output  adc2_csn_conv,
    output  adc2_spi_sclk,
    output  adc2_spi_mosi,
    input   adc2_spi_miso,

    output  adc3_csn_conv,
    output  adc3_spi_sclk,
    output  adc3_spi_mosi,
    input   adc3_spi_miso

);

assign adc0_csn_conv = (SSCNT >= 1) ? slave_select[0] : 1;
assign adc0_spi_sclk = spi_sclk;
assign adc0_spi_mosi = spi_mosi;

assign adc1_csn_conv = (SSCNT >= 2) ? slave_select[1] : 1;
assign adc1_spi_sclk = spi_sclk;
assign adc1_spi_mosi = spi_mosi;

assign adc2_csn_conv = (SSCNT >= 3) ? slave_select[2] : 1;
assign adc2_spi_sclk = spi_sclk;
assign adc2_spi_mosi = spi_mosi;

assign adc3_csn_conv = (SSCNT >= 4) ? slave_select[3] : 1;
assign adc3_spi_sclk = spi_sclk;
assign adc3_spi_mosi = spi_mosi;

always @* begin

    spi_miso = 0;

    if (SSCNT == 1) case (slave_select)
        1'b0:    spi_miso = adc0_spi_miso;
    endcase

    if (SSCNT == 2) case (slave_select)
        2'b10:    spi_miso = adc0_spi_miso;
        2'b01:    spi_miso = adc1_spi_miso;
    endcase

    if (SSCNT == 3) case (slave_select)
        3'b110:    spi_miso = adc0_spi_miso;
        3'b101:    spi_miso = adc1_spi_miso;
        3'b011:    spi_miso = adc2_spi_miso;
    endcase

    if (SSCNT == 4) case (slave_select)
        4'b1110:    spi_miso = adc0_spi_miso;
        4'b1101:    spi_miso = adc1_spi_miso;
        4'b1011:    spi_miso = adc2_spi_miso;
        4'b0111:    spi_miso = adc3_spi_miso;
    endcase
end


endmodule