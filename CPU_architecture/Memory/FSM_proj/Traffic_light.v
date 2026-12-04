module traf_lt(clk,rst,light);
  input clk;
  input rst;
  output reg [2:0] light;
  parameter s0=0,s1=1,s2=2;
  parameter red=3'b100,grn=3'b010,yel=3'b001;
  reg [2:0] state;
  reg [3:0] count;
  
  always@(posedge clk or posedge rst)
    if(rst)
      begin
        state<=s0;
        count<=0;
      end
  else
    begin
    case(state)
      s0:
        begin
          if (count==4)
            begin
            state<=s1;
            count<=0;
            end
          else
            count<=count+1;
        end
      s1:
        begin
          if(count==3)
            begin
            state<=s2;
            count<=0;
            end
          else
            count<=count+1;
        end
        
      s2:
        begin
          if (count==2)
            begin
            state<=s0;
            count<=0;
            end
          else 
            count<=count+1;
        end
      default: 
        begin
          state<=s0;
          count<=0;
        end
    endcase
    end
  
  always@(*)
    begin
    case(state)
      s0:light=red;
      s1:light=grn;
      s2:light=yel;
      default: light=red;
    endcase
    end
endmodule
