// 조준 BGM (160 BPM, 30초): 평소 게임 중
//   start 펄스 = 한 번 연주, start 를 1로 두면 반복. rst = 1 이면 멈추고 처음으로.
module bgm_aim #(
    parameter integer CLK_HZ = 1_000_000
)(
    input      clk,
    input      rst,
    input      start,
    output reg busy,
    output reg piezo
);
    localparam UNIT = (CLK_HZ / 32) * 3;
    localparam GAP  = CLK_HZ / 80;   // 음 사이 12.5 ms
    localparam LAST = 9'd151;

    localparam R = 0;
    localparam A2 = CLK_HZ/(2*110);
    localparam C3 = CLK_HZ/(2*131);
    localparam D3 = CLK_HZ/(2*147);
    localparam G3 = CLK_HZ/(2*196);
    localparam A3 = CLK_HZ/(2*220);
    localparam As3 = CLK_HZ/(2*233);
    localparam C4 = CLK_HZ/(2*262);
    localparam Cs4 = CLK_HZ/(2*277);
    localparam D4 = CLK_HZ/(2*294);
    localparam E4 = CLK_HZ/(2*330);
    localparam F4 = CLK_HZ/(2*349);
    localparam G4 = CLK_HZ/(2*392);
    localparam A4 = CLK_HZ/(2*440);
    localparam Cs5 = CLK_HZ/(2*554);

    reg [8:0]  idx;
    reg [31:0] half, len;
    reg        stac;                 // 1: 음 끝에 무음
    reg [31:0] tcnt, dcnt;

    always @(*) begin
        case (idx)
            9'd0: begin half = D3; len = 2*UNIT; stac = 1; end
            9'd1: begin half = R; len = 2*UNIT; stac = 1; end
            9'd2: begin half = A3; len = 2*UNIT; stac = 1; end
            9'd3: begin half = R; len = 2*UNIT; stac = 1; end
            9'd4: begin half = D3; len = 2*UNIT; stac = 1; end
            9'd5: begin half = R; len = 2*UNIT; stac = 1; end
            9'd6: begin half = F4; len = 2*UNIT; stac = 1; end
            9'd7: begin half = E4; len = 2*UNIT; stac = 1; end
            9'd8: begin half = D3; len = 2*UNIT; stac = 1; end
            9'd9: begin half = R; len = 2*UNIT; stac = 1; end
            9'd10: begin half = A3; len = 2*UNIT; stac = 1; end
            9'd11: begin half = R; len = 2*UNIT; stac = 1; end
            9'd12: begin half = D3; len = 2*UNIT; stac = 1; end
            9'd13: begin half = R; len = 2*UNIT; stac = 1; end
            9'd14: begin half = D4; len = 4*UNIT; stac = 1; end
            9'd15: begin half = C3; len = 2*UNIT; stac = 1; end
            9'd16: begin half = R; len = 2*UNIT; stac = 1; end
            9'd17: begin half = G3; len = 2*UNIT; stac = 1; end
            9'd18: begin half = R; len = 2*UNIT; stac = 1; end
            9'd19: begin half = C3; len = 2*UNIT; stac = 1; end
            9'd20: begin half = R; len = 2*UNIT; stac = 1; end
            9'd21: begin half = E4; len = 2*UNIT; stac = 1; end
            9'd22: begin half = D4; len = 2*UNIT; stac = 1; end
            9'd23: begin half = C3; len = 2*UNIT; stac = 1; end
            9'd24: begin half = R; len = 2*UNIT; stac = 1; end
            9'd25: begin half = G3; len = 2*UNIT; stac = 1; end
            9'd26: begin half = R; len = 2*UNIT; stac = 1; end
            9'd27: begin half = C3; len = 2*UNIT; stac = 1; end
            9'd28: begin half = R; len = 2*UNIT; stac = 1; end
            9'd29: begin half = C4; len = 4*UNIT; stac = 1; end
            9'd30: begin half = As3; len = 2*UNIT; stac = 1; end
            9'd31: begin half = D4; len = 2*UNIT; stac = 1; end
            9'd32: begin half = F4; len = 2*UNIT; stac = 1; end
            9'd33: begin half = D4; len = 2*UNIT; stac = 1; end
            9'd34: begin half = As3; len = 2*UNIT; stac = 1; end
            9'd35: begin half = D4; len = 2*UNIT; stac = 1; end
            9'd36: begin half = A4; len = 4*UNIT; stac = 1; end
            9'd37: begin half = G3; len = 2*UNIT; stac = 1; end
            9'd38: begin half = As3; len = 2*UNIT; stac = 1; end
            9'd39: begin half = D4; len = 2*UNIT; stac = 1; end
            9'd40: begin half = As3; len = 2*UNIT; stac = 1; end
            9'd41: begin half = G3; len = 2*UNIT; stac = 1; end
            9'd42: begin half = As3; len = 2*UNIT; stac = 1; end
            9'd43: begin half = G4; len = 4*UNIT; stac = 1; end
            9'd44: begin half = A3; len = 2*UNIT; stac = 1; end
            9'd45: begin half = Cs4; len = 2*UNIT; stac = 1; end
            9'd46: begin half = E4; len = 2*UNIT; stac = 1; end
            9'd47: begin half = Cs4; len = 2*UNIT; stac = 1; end
            9'd48: begin half = A3; len = 2*UNIT; stac = 1; end
            9'd49: begin half = Cs4; len = 2*UNIT; stac = 1; end
            9'd50: begin half = A4; len = 4*UNIT; stac = 1; end
            9'd51: begin half = A3; len = 1*UNIT; stac = 1; end
            9'd52: begin half = R; len = 1*UNIT; stac = 1; end
            9'd53: begin half = A3; len = 1*UNIT; stac = 1; end
            9'd54: begin half = R; len = 1*UNIT; stac = 1; end
            9'd55: begin half = A3; len = 1*UNIT; stac = 1; end
            9'd56: begin half = R; len = 1*UNIT; stac = 1; end
            9'd57: begin half = A3; len = 1*UNIT; stac = 1; end
            9'd58: begin half = R; len = 1*UNIT; stac = 1; end
            9'd59: begin half = Cs4; len = 2*UNIT; stac = 1; end
            9'd60: begin half = E4; len = 2*UNIT; stac = 1; end
            9'd61: begin half = A4; len = 2*UNIT; stac = 1; end
            9'd62: begin half = Cs5; len = 2*UNIT; stac = 1; end
            9'd63: begin half = D3; len = 2*UNIT; stac = 1; end
            9'd64: begin half = R; len = 2*UNIT; stac = 1; end
            9'd65: begin half = A3; len = 2*UNIT; stac = 1; end
            9'd66: begin half = R; len = 2*UNIT; stac = 1; end
            9'd67: begin half = D3; len = 2*UNIT; stac = 1; end
            9'd68: begin half = R; len = 2*UNIT; stac = 1; end
            9'd69: begin half = F4; len = 2*UNIT; stac = 1; end
            9'd70: begin half = E4; len = 2*UNIT; stac = 1; end
            9'd71: begin half = D3; len = 2*UNIT; stac = 1; end
            9'd72: begin half = R; len = 2*UNIT; stac = 1; end
            9'd73: begin half = A3; len = 2*UNIT; stac = 1; end
            9'd74: begin half = R; len = 2*UNIT; stac = 1; end
            9'd75: begin half = D3; len = 2*UNIT; stac = 1; end
            9'd76: begin half = R; len = 2*UNIT; stac = 1; end
            9'd77: begin half = D4; len = 4*UNIT; stac = 1; end
            9'd78: begin half = C3; len = 2*UNIT; stac = 1; end
            9'd79: begin half = R; len = 2*UNIT; stac = 1; end
            9'd80: begin half = G3; len = 2*UNIT; stac = 1; end
            9'd81: begin half = R; len = 2*UNIT; stac = 1; end
            9'd82: begin half = C3; len = 2*UNIT; stac = 1; end
            9'd83: begin half = R; len = 2*UNIT; stac = 1; end
            9'd84: begin half = E4; len = 2*UNIT; stac = 1; end
            9'd85: begin half = D4; len = 2*UNIT; stac = 1; end
            9'd86: begin half = C3; len = 2*UNIT; stac = 1; end
            9'd87: begin half = R; len = 2*UNIT; stac = 1; end
            9'd88: begin half = G3; len = 2*UNIT; stac = 1; end
            9'd89: begin half = R; len = 2*UNIT; stac = 1; end
            9'd90: begin half = C3; len = 2*UNIT; stac = 1; end
            9'd91: begin half = R; len = 2*UNIT; stac = 1; end
            9'd92: begin half = C4; len = 4*UNIT; stac = 1; end
            9'd93: begin half = D3; len = 2*UNIT; stac = 1; end
            9'd94: begin half = D4; len = 2*UNIT; stac = 1; end
            9'd95: begin half = D3; len = 2*UNIT; stac = 1; end
            9'd96: begin half = F4; len = 2*UNIT; stac = 1; end
            9'd97: begin half = D3; len = 2*UNIT; stac = 1; end
            9'd98: begin half = A4; len = 4*UNIT; stac = 1; end
            9'd99: begin half = R; len = 2*UNIT; stac = 1; end
            9'd100: begin half = C3; len = 2*UNIT; stac = 1; end
            9'd101: begin half = C4; len = 2*UNIT; stac = 1; end
            9'd102: begin half = C3; len = 2*UNIT; stac = 1; end
            9'd103: begin half = E4; len = 2*UNIT; stac = 1; end
            9'd104: begin half = C3; len = 2*UNIT; stac = 1; end
            9'd105: begin half = G4; len = 4*UNIT; stac = 1; end
            9'd106: begin half = R; len = 2*UNIT; stac = 1; end
            9'd107: begin half = As3; len = 2*UNIT; stac = 1; end
            9'd108: begin half = D4; len = 2*UNIT; stac = 1; end
            9'd109: begin half = As3; len = 2*UNIT; stac = 1; end
            9'd110: begin half = F4; len = 2*UNIT; stac = 1; end
            9'd111: begin half = A3; len = 2*UNIT; stac = 1; end
            9'd112: begin half = E4; len = 2*UNIT; stac = 1; end
            9'd113: begin half = A3; len = 2*UNIT; stac = 1; end
            9'd114: begin half = Cs4; len = 2*UNIT; stac = 1; end
            9'd115: begin half = D3; len = 2*UNIT; stac = 1; end
            9'd116: begin half = A3; len = 2*UNIT; stac = 1; end
            9'd117: begin half = D4; len = 2*UNIT; stac = 1; end
            9'd118: begin half = R; len = 2*UNIT; stac = 1; end
            9'd119: begin half = A2; len = 2*UNIT; stac = 1; end
            9'd120: begin half = R; len = 2*UNIT; stac = 1; end
            9'd121: begin half = D3; len = 4*UNIT; stac = 1; end
            9'd122: begin half = D3; len = 2*UNIT; stac = 1; end
            9'd123: begin half = R; len = 2*UNIT; stac = 1; end
            9'd124: begin half = A3; len = 2*UNIT; stac = 1; end
            9'd125: begin half = R; len = 2*UNIT; stac = 1; end
            9'd126: begin half = D3; len = 2*UNIT; stac = 1; end
            9'd127: begin half = R; len = 2*UNIT; stac = 1; end
            9'd128: begin half = F4; len = 2*UNIT; stac = 1; end
            9'd129: begin half = E4; len = 2*UNIT; stac = 1; end
            9'd130: begin half = D3; len = 2*UNIT; stac = 1; end
            9'd131: begin half = R; len = 2*UNIT; stac = 1; end
            9'd132: begin half = A3; len = 2*UNIT; stac = 1; end
            9'd133: begin half = R; len = 2*UNIT; stac = 1; end
            9'd134: begin half = D3; len = 2*UNIT; stac = 1; end
            9'd135: begin half = R; len = 2*UNIT; stac = 1; end
            9'd136: begin half = D4; len = 4*UNIT; stac = 1; end
            9'd137: begin half = C3; len = 2*UNIT; stac = 1; end
            9'd138: begin half = R; len = 2*UNIT; stac = 1; end
            9'd139: begin half = G3; len = 2*UNIT; stac = 1; end
            9'd140: begin half = R; len = 2*UNIT; stac = 1; end
            9'd141: begin half = C3; len = 2*UNIT; stac = 1; end
            9'd142: begin half = R; len = 2*UNIT; stac = 1; end
            9'd143: begin half = E4; len = 2*UNIT; stac = 1; end
            9'd144: begin half = D4; len = 2*UNIT; stac = 1; end
            9'd145: begin half = C3; len = 2*UNIT; stac = 1; end
            9'd146: begin half = R; len = 2*UNIT; stac = 1; end
            9'd147: begin half = G3; len = 2*UNIT; stac = 1; end
            9'd148: begin half = R; len = 2*UNIT; stac = 1; end
            9'd149: begin half = C3; len = 2*UNIT; stac = 1; end
            9'd150: begin half = R; len = 2*UNIT; stac = 1; end
            9'd151: begin half = C4; len = 4*UNIT; stac = 1; end
            default: begin half = R; len = UNIT; stac = 1; end
        endcase
    end

    always @(posedge clk) begin
        if (rst || !busy) begin
            piezo <= 0; idx <= 0; tcnt <= 0; dcnt <= 0;
            busy <= !rst && start;
        end else if (dcnt >= len - 1) begin
            dcnt <= 0; tcnt <= 0; piezo <= 0;
            if (idx == LAST) busy <= 0;
            else             idx  <= idx + 1;
        end else begin
            dcnt <= dcnt + 1;
            if (half == 0 || (stac && dcnt >= len - GAP)) begin
                piezo <= 0; tcnt <= 0;
            end else if (tcnt >= half - 1) begin
                piezo <= ~piezo; tcnt <= 0;
            end else
                tcnt <= tcnt + 1;
        end
    end
endmodule
