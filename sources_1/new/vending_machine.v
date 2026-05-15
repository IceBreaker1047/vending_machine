`timescale 1ns / 1ps

module vending_machine(
    input clk,
    input rst,
    input [1:0] in,
    input sel,
    output reg out,
    output reg [7:0] change
);

parameter s0 = 2'b00; // IDLE
parameter s1 = 2'b01; // ACCEPT
parameter s2 = 2'b10; // DISPENSE

parameter PROD_A = 10;
parameter PROD_B = 15;

reg [1:0] c_state, n_state;

reg [7:0] balance;
reg [7:0] price;

always @(*)
begin
    if(sel == 0)
        price = PROD_A;
    else
        price = PROD_B;
end

always @(posedge clk or posedge rst)
begin
    if(rst)
    begin
        c_state <= s0;
        balance <= 0;
    end

    else
    begin
        c_state <= n_state;

        case(c_state)

            s0:
            begin
                if(in == 2'b01)
                    balance <= 5;

                else if(in == 2'b10)
                    balance <= 10;
            end

            s1:
            begin
                if(in == 2'b01)
                    balance <= balance + 5;

                else if(in == 2'b10)
                    balance <= balance + 10;

                else
                    balance <= balance;
            end

            s2:
            begin
                balance <= 0;
            end

            default:
            begin
                balance <= 0;
            end

        endcase
    end
end

always @(*)
begin

    n_state = c_state;

    out = 0;
    change = 0;

    case(c_state)

        s0:
        begin
            if(in == 2'b00)
                n_state = s0;

            else
                n_state = s1;
        end

        s1:
        begin

            if(
                ((in == 2'b01) && ((balance + 5) >= price)) ||
                ((in == 2'b10) && ((balance + 10) >= price))
              )
            begin
                n_state = s2;
            end

            else
            begin
                n_state = s1;
            end

        end

        s2:
        begin

            out = 1;

            if(in == 2'b01)
            begin
                if((balance + 5) > price)
                    change = (balance + 5) - price;
            end

            else if(in == 2'b10)
            begin
                if((balance + 10) > price)
                    change = (balance + 10) - price;
            end

            n_state = s0;

        end

        default:
        begin
            n_state = s0;
        end

    endcase

end

endmodule