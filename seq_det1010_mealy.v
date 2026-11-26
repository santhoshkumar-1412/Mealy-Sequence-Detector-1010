`timescale 1ns/1ps
module seq_det_1010_mealy(y,x,clk,rst);
output reg y;
input x,clk,rst;
reg [1:0] state,next_state;
parameter A=2'b00,
          B=2'b01,
          C=2'b10,
          D=2'b11;
always @(posedge clk or posedge rst)
begin
    if(rst)  state <= A;
    else     state <= next_state;
end
always @(*)
begin
  next_state = A;
  y = 0;
  case(state)
  A: if(x==1) next_state = B;
       else   next_state = A;
  B: if(x==1) next_state = B;
       else   next_state = C;
  C: if(x==1) next_state = D;
       else   next_state = A;
  D: if(x==1) next_state = B;
      else begin
           next_state = C;
           y = 1;
       end
    default:
    begin
        next_state = A;
        y = 0;
    end
    endcase
end
endmodule
