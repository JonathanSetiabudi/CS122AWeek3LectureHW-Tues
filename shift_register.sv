module shift_register (
    input wire Clk,
    input wire rst,
    input wire data,
    input wire wr_en,
    output logic [31:0] out
); 
    // MSB when DIRECTION == 1
    // LSB when DIRECTION == 0;
    parameter DIRECTION = 1;
    always @(posedge Clk) begin
        if(rst) begin
            out <= 32'b0;
        end else if(wr_en) begin
            if(DIRECTION == 1) begin
                out <= {data, out[31:1]};
            end else begin
                out <= {out[30:0], data};
            end
        end
    end
endmodule