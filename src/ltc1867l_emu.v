
//=============================================================================
//                   ------->  Revision History  <------
//=============================================================================
//
//   Date     Who   Ver  Changes
//=============================================================================
// 10-Mar-26  DWW     1  Initial creation
//=============================================================================

/*
    This is a very basic emulator for an LTC-1867L 8-channel 16-bit ADC
*/


module ltc1867l_emu
(
    input clk,
    input  csn_conv,
    input  spi_sclk,
    input  spi_mosi,
    output spi_miso,

    input[127:0] adc_data
);
genvar i;

// Break ADC data into 8 distinct channels
wire[15:0] adc_value[0:7];
for (i=0; i<8; i=i+1) begin
    assign adc_value[i] = adc_data[i*16 +: 16];
end

// The top bit of this is connected to spi_msio
reg[15:0] adc_sr;
assign spi_miso = adc_sr[15];

// This is the command word that will be clocked in
reg[15:0] cmd_word;

// Extract the new channel number from the command word
wire[2:0] new_channel = {cmd_word[13], cmd_word[12], cmd_word[14]};

//-----------------------------------------------------------------------------
// We need to detect edges of csn_conv
reg prior_csn_conv;
//-----------------------------------------------------------------------------
always @(posedge clk) begin
    prior_csn_conv <= csn_conv;
end
wire csn_conv_rising  = (prior_csn_conv == 0) & (csn_conv == 1);
wire csn_conv_falling = (prior_csn_conv == 1) & (csn_conv == 0);
//-----------------------------------------------------------------------------

//-----------------------------------------------------------------------------
// We need to detect edges of spi_sclk
//-----------------------------------------------------------------------------
reg prior_spi_sclk;
wire this_spi_sclk = spi_sclk & (csn_conv == 0);
always @(posedge clk) begin
    prior_spi_sclk <= this_spi_sclk;
end
wire spi_sclk_rising  = (prior_spi_sclk == 0) & (this_spi_sclk == 1);
wire spi_sclk_falling = (prior_spi_sclk == 1) & (this_spi_sclk == 0);
//-----------------------------------------------------------------------------


always @(posedge clk) begin
    if (spi_sclk_rising)
        cmd_word <= (cmd_word << 1) | spi_mosi;
    if (spi_sclk_falling)
        adc_sr <= (adc_sr << 1);
    if (csn_conv_rising)
        adc_sr <= adc_value[new_channel];
end




endmodule

