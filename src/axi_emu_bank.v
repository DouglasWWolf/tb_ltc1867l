//====================================================================================
//                        ------->  Revision History  <------
//====================================================================================
//
//   Date     Who   Ver  Changes
//====================================================================================
// 10-Mar-26  DWW     1  Initial creation
//====================================================================================

/*
    Provides AXI register access to data for four 8-channel, 16-bit ADC emulators
*/

module axi_emu_bank # (parameter AW=8)
(
    input clk, resetn,

    output reg[127:0] adc_0, adc_1, adc_2, adc_3,

    //================== This is an AXI4-Lite slave interface ==================
        
    // "Specify write address"              -- Master --    -- Slave --
    input[AW-1:0]                           S_AXI_AWADDR,   
    input                                   S_AXI_AWVALID,  
    input[   2:0]                           S_AXI_AWPROT,
    output                                                  S_AXI_AWREADY,


    // "Write Data"                         -- Master --    -- Slave --
    input[31:0]                             S_AXI_WDATA,      
    input                                   S_AXI_WVALID,
    input[ 3:0]                             S_AXI_WSTRB,
    output                                                  S_AXI_WREADY,

    // "Send Write Response"                -- Master --    -- Slave --
    output[1:0]                                             S_AXI_BRESP,
    output                                                  S_AXI_BVALID,
    input                                   S_AXI_BREADY,

    // "Specify read address"               -- Master --    -- Slave --
    input[AW-1:0]                           S_AXI_ARADDR,     
    input[   2:0]                           S_AXI_ARPROT,     
    input                                   S_AXI_ARVALID,
    output                                                  S_AXI_ARREADY,

    // "Read data back to master"           -- Master --    -- Slave --
    output[31:0]                                            S_AXI_RDATA,
    output                                                  S_AXI_RVALID,
    output[ 1:0]                                            S_AXI_RRESP,
    input                                   S_AXI_RREADY
    //==========================================================================
);  



//==========================================================================
// We'll communicate with the AXI4-Lite Slave core with these signals.
//==========================================================================
// AXI Slave Handler Interface for write requests
wire[  31:0]  ashi_windx;     // Input   Write register-index
wire[AW-1:0]  ashi_waddr;     // Input:  Write-address
wire[  31:0]  ashi_wdata;     // Input:  Write-data
wire          ashi_write;     // Input:  1 = Handle a write request
reg [   1:0]  ashi_wresp;     // Output: Write-response (OKAY, DECERR, SLVERR)
wire          ashi_widle;     // Output: 1 = Write state machine is idle

// AXI Slave Handler Interface for read requests
wire[  31:0]  ashi_rindx;     // Input   Read register-index
wire[AW-1:0]  ashi_raddr;     // Input:  Read-address
wire          ashi_read;      // Input:  1 = Handle a read request
reg [  31:0]  ashi_rdata;     // Output: Read data
reg [   1:0]  ashi_rresp;     // Output: Read-response (OKAY, DECERR, SLVERR);
wire          ashi_ridle;     // Output: 1 = Read state machine is idle
//==========================================================================

// The state of the state-machines that handle AXI4-Lite read and AXI4-Lite write
reg ashi_write_state, ashi_read_state;

// The AXI4 slave state machines are idle when in state 0 and their "start" signals are low
assign ashi_widle = (ashi_write == 0) && (ashi_write_state == 0);
assign ashi_ridle = (ashi_read  == 0) && (ashi_read_state  == 0);
   
// These are the valid values for ashi_rresp and ashi_wresp
localparam OKAY   = 0;
localparam SLVERR = 2;
localparam DECERR = 3;


//==========================================================================
// This state machine handles AXI4-Lite write requests
//==========================================================================
always @(posedge clk) begin

    // If we're in reset, initialize important registers
    if (resetn == 0) begin
        ashi_write_state  <= 0;
        adc_0 <= 128'h0007_0006_0005_0004_0003_0002_0001_0000;
        adc_1 <= 128'h0107_0106_0105_0104_0103_0102_0101_0100;
        adc_2 <= 128'h0207_0206_0205_0204_0203_0202_0201_0200;
        adc_3 <= 128'h0307_0306_0305_0304_0303_0302_0301_0300;                
    end

    // Otherwise, we're not in reset...
    else case (ashi_write_state)
        
        // If an AXI write-request has occured...
        0:  if (ashi_write) begin
       
                // Assume for the moment that the result will be OKAY
                ashi_wresp <= OKAY;              
            
                // ashi_windex = index of register to be written
                case (ashi_windx)

                     0:  adc_0[0*16 +: 16] <= ashi_wdata;               
                     1:  adc_0[1*16 +: 16] <= ashi_wdata;               
                     2:  adc_0[2*16 +: 16] <= ashi_wdata;               
                     3:  adc_0[3*16 +: 16] <= ashi_wdata;               
                     4:  adc_0[4*16 +: 16] <= ashi_wdata;               
                     5:  adc_0[5*16 +: 16] <= ashi_wdata;               
                     6:  adc_0[6*16 +: 16] <= ashi_wdata;               
                     7:  adc_0[7*16 +: 16] <= ashi_wdata;               

                     8:  adc_1[0*16 +: 16] <= ashi_wdata;               
                     9:  adc_1[1*16 +: 16] <= ashi_wdata;               
                    10:  adc_1[2*16 +: 16] <= ashi_wdata;               
                    11:  adc_1[3*16 +: 16] <= ashi_wdata;               
                    12:  adc_1[4*16 +: 16] <= ashi_wdata;               
                    13:  adc_1[5*16 +: 16] <= ashi_wdata;               
                    14:  adc_1[6*16 +: 16] <= ashi_wdata;               
                    15:  adc_1[7*16 +: 16] <= ashi_wdata;               

                    16:  adc_2[0*16 +: 16] <= ashi_wdata;               
                    17:  adc_2[1*16 +: 16] <= ashi_wdata;               
                    18:  adc_2[2*16 +: 16] <= ashi_wdata;               
                    19:  adc_2[3*16 +: 16] <= ashi_wdata;               
                    20:  adc_2[4*16 +: 16] <= ashi_wdata;               
                    21:  adc_2[5*16 +: 16] <= ashi_wdata;               
                    22:  adc_2[6*16 +: 16] <= ashi_wdata;               
                    23:  adc_2[7*16 +: 16] <= ashi_wdata;               

                    24:  adc_3[0*16 +: 16] <= ashi_wdata;               
                    25:  adc_3[1*16 +: 16] <= ashi_wdata;               
                    26:  adc_3[2*16 +: 16] <= ashi_wdata;               
                    27:  adc_3[3*16 +: 16] <= ashi_wdata;               
                    28:  adc_3[4*16 +: 16] <= ashi_wdata;               
                    29:  adc_3[5*16 +: 16] <= ashi_wdata;               
                    30:  adc_3[6*16 +: 16] <= ashi_wdata;               
                    31:  adc_3[7*16 +: 16] <= ashi_wdata;               


                    // Writes to any other register are a decode-error
                    default: ashi_wresp <= DECERR;
                endcase
            end

        // Dummy state, doesn't do anything
        1: ashi_write_state <= 0;

    endcase
end
//==========================================================================



//==========================================================================
// World's simplest state machine for handling AXI4-Lite read requests
//==========================================================================
always @(posedge clk) begin

    // If we're in reset, initialize important registers
    if (resetn == 0) begin
        ashi_read_state <= 0;
    
    // If we're not in reset, and a read-request has occured...        
    end else if (ashi_read) begin
   
        // Assume for the moment that the result will be OKAY
        ashi_rresp <= OKAY;              
        
        // ashi_rindex = index of register to be read
        case (ashi_rindx)
            
            // Allow a read from any valid register                
             0: ashi_rdata <= adc_0[0*16 +: 16];
             1: ashi_rdata <= adc_0[1*16 +: 16];
             2: ashi_rdata <= adc_0[2*16 +: 16];
             3: ashi_rdata <= adc_0[3*16 +: 16];                          
             4: ashi_rdata <= adc_0[4*16 +: 16];
             5: ashi_rdata <= adc_0[5*16 +: 16];
             6: ashi_rdata <= adc_0[6*16 +: 16];
             7: ashi_rdata <= adc_0[7*16 +: 16];                          

             8: ashi_rdata <= adc_1[0*16 +: 16];
             9: ashi_rdata <= adc_1[1*16 +: 16];
            10: ashi_rdata <= adc_1[2*16 +: 16];
            11: ashi_rdata <= adc_1[3*16 +: 16];                          
            12: ashi_rdata <= adc_1[4*16 +: 16];
            13: ashi_rdata <= adc_1[5*16 +: 16];
            14: ashi_rdata <= adc_1[6*16 +: 16];
            15: ashi_rdata <= adc_1[7*16 +: 16];                          

            16: ashi_rdata <= adc_2[0*16 +: 16];
            17: ashi_rdata <= adc_2[1*16 +: 16];
            18: ashi_rdata <= adc_2[2*16 +: 16];
            19: ashi_rdata <= adc_2[3*16 +: 16];                          
            20: ashi_rdata <= adc_2[4*16 +: 16];
            21: ashi_rdata <= adc_2[5*16 +: 16];
            22: ashi_rdata <= adc_2[6*16 +: 16];
            23: ashi_rdata <= adc_2[7*16 +: 16];                          

            24: ashi_rdata <= adc_3[0*16 +: 16];
            25: ashi_rdata <= adc_3[1*16 +: 16];
            26: ashi_rdata <= adc_3[2*16 +: 16];
            27: ashi_rdata <= adc_3[3*16 +: 16];                          
            28: ashi_rdata <= adc_3[4*16 +: 16];
            29: ashi_rdata <= adc_3[5*16 +: 16];
            30: ashi_rdata <= adc_3[6*16 +: 16];
            31: ashi_rdata <= adc_3[7*16 +: 16];                          


            // Reads of any other register are a decode-error
            default: ashi_rresp <= DECERR;

        endcase
    end
end
//==========================================================================



//==========================================================================
// This connects us to an AXI4-Lite slave core
//==========================================================================
axi4_lite_slave#(.AW(AW)) i_axi4lite_slave
(
    .clk            (clk),
    .resetn         (resetn),
    
    // AXI AW channel
    .AXI_AWADDR     (S_AXI_AWADDR),
    .AXI_AWPROT     (S_AXI_AWPROT),
    .AXI_AWVALID    (S_AXI_AWVALID),   
    .AXI_AWREADY    (S_AXI_AWREADY),
    
    // AXI W channel
    .AXI_WDATA      (S_AXI_WDATA),
    .AXI_WVALID     (S_AXI_WVALID),
    .AXI_WSTRB      (S_AXI_WSTRB),
    .AXI_WREADY     (S_AXI_WREADY),

    // AXI B channel
    .AXI_BRESP      (S_AXI_BRESP),
    .AXI_BVALID     (S_AXI_BVALID),
    .AXI_BREADY     (S_AXI_BREADY),

    // AXI AR channel
    .AXI_ARADDR     (S_AXI_ARADDR), 
    .AXI_ARPROT     (S_AXI_ARPROT),
    .AXI_ARVALID    (S_AXI_ARVALID),
    .AXI_ARREADY    (S_AXI_ARREADY),

    // AXI R channel
    .AXI_RDATA      (S_AXI_RDATA),
    .AXI_RVALID     (S_AXI_RVALID),
    .AXI_RRESP      (S_AXI_RRESP),
    .AXI_RREADY     (S_AXI_RREADY),

    // ASHI write-request registers
    .ASHI_WADDR     (ashi_waddr),
    .ASHI_WINDX     (ashi_windx),
    .ASHI_WDATA     (ashi_wdata),
    .ASHI_WRITE     (ashi_write),
    .ASHI_WRESP     (ashi_wresp),
    .ASHI_WIDLE     (ashi_widle),

    // ASHI read registers
    .ASHI_RADDR     (ashi_raddr),
    .ASHI_RINDX     (ashi_rindx),
    .ASHI_RDATA     (ashi_rdata),
    .ASHI_READ      (ashi_read ),
    .ASHI_RRESP     (ashi_rresp),
    .ASHI_RIDLE     (ashi_ridle)
);
//==========================================================================



endmodule
