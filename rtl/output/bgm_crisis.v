// 위기 BGM (192 BPM, 30초): 한쪽 체력이 20 이하일 때
//   start 펄스 = 한 번 연주, start 를 1로 두면 반복. rst = 1 이면 멈추고 처음으로.
module bgm_crisis #(
    parameter integer CLK_HZ = 1_000_000
)(
    input      clk,
    input      rst,
    input      start,
    output reg busy,
    output reg piezo
);
    localparam UNIT = (CLK_HZ / 64) * 5;
    localparam GAP  = CLK_HZ / 80;   // 음 사이 12.5 ms
    localparam LAST = 9'd236;

    localparam B2 = CLK_HZ/(2*123);
    localparam C3 = CLK_HZ/(2*131);
    localparam D3 = CLK_HZ/(2*147);
    localparam E3 = CLK_HZ/(2*165);
    localparam G3 = CLK_HZ/(2*196);
    localparam A3 = CLK_HZ/(2*220);
    localparam B3 = CLK_HZ/(2*247);
    localparam C4 = CLK_HZ/(2*262);
    localparam D4 = CLK_HZ/(2*294);
    localparam Ds4 = CLK_HZ/(2*311);
    localparam E4 = CLK_HZ/(2*330);
    localparam Fs4 = CLK_HZ/(2*370);
    localparam G4 = CLK_HZ/(2*392);
    localparam A4 = CLK_HZ/(2*440);
    localparam B4 = CLK_HZ/(2*494);
    localparam C5 = CLK_HZ/(2*523);
    localparam D5 = CLK_HZ/(2*587);
    localparam Ds5 = CLK_HZ/(2*622);
    localparam E5 = CLK_HZ/(2*659);
    localparam Fs5 = CLK_HZ/(2*740);

    localparam R = 0;
    reg [8:0]  idx;
    reg [31:0] half, len;
    reg        stac;                 // 1: 음 끝에 무음
    reg [31:0] tcnt, dcnt;

    always @(*) begin
        case (idx)
            9'd0: begin half = E3; len = 1*UNIT; stac = 1; end
            9'd1: begin half = E3; len = 1*UNIT; stac = 1; end
            9'd2: begin half = E4; len = 2*UNIT; stac = 1; end
            9'd3: begin half = E3; len = 1*UNIT; stac = 1; end
            9'd4: begin half = E3; len = 1*UNIT; stac = 1; end
            9'd5: begin half = G4; len = 2*UNIT; stac = 1; end
            9'd6: begin half = E3; len = 1*UNIT; stac = 1; end
            9'd7: begin half = E3; len = 1*UNIT; stac = 1; end
            9'd8: begin half = B4; len = 2*UNIT; stac = 1; end
            9'd9: begin half = A4; len = 2*UNIT; stac = 1; end
            9'd10: begin half = G4; len = 2*UNIT; stac = 1; end
            9'd11: begin half = E3; len = 1*UNIT; stac = 1; end
            9'd12: begin half = E3; len = 1*UNIT; stac = 1; end
            9'd13: begin half = E4; len = 2*UNIT; stac = 1; end
            9'd14: begin half = E3; len = 1*UNIT; stac = 1; end
            9'd15: begin half = E3; len = 1*UNIT; stac = 1; end
            9'd16: begin half = G4; len = 2*UNIT; stac = 1; end
            9'd17: begin half = E3; len = 1*UNIT; stac = 1; end
            9'd18: begin half = E3; len = 1*UNIT; stac = 1; end
            9'd19: begin half = Fs4; len = 4*UNIT; stac = 1; end
            9'd20: begin half = Ds4; len = 2*UNIT; stac = 1; end
            9'd21: begin half = C3; len = 1*UNIT; stac = 1; end
            9'd22: begin half = C3; len = 1*UNIT; stac = 1; end
            9'd23: begin half = C4; len = 2*UNIT; stac = 1; end
            9'd24: begin half = C3; len = 1*UNIT; stac = 1; end
            9'd25: begin half = C3; len = 1*UNIT; stac = 1; end
            9'd26: begin half = E4; len = 2*UNIT; stac = 1; end
            9'd27: begin half = C3; len = 1*UNIT; stac = 1; end
            9'd28: begin half = C3; len = 1*UNIT; stac = 1; end
            9'd29: begin half = G4; len = 2*UNIT; stac = 1; end
            9'd30: begin half = C5; len = 4*UNIT; stac = 1; end
            9'd31: begin half = D3; len = 1*UNIT; stac = 1; end
            9'd32: begin half = D3; len = 1*UNIT; stac = 1; end
            9'd33: begin half = D4; len = 2*UNIT; stac = 1; end
            9'd34: begin half = D3; len = 1*UNIT; stac = 1; end
            9'd35: begin half = D3; len = 1*UNIT; stac = 1; end
            9'd36: begin half = Fs4; len = 2*UNIT; stac = 1; end
            9'd37: begin half = D3; len = 1*UNIT; stac = 1; end
            9'd38: begin half = D3; len = 1*UNIT; stac = 1; end
            9'd39: begin half = A4; len = 2*UNIT; stac = 1; end
            9'd40: begin half = D5; len = 4*UNIT; stac = 1; end
            9'd41: begin half = E4; len = 1*UNIT; stac = 1; end
            9'd42: begin half = B3; len = 1*UNIT; stac = 1; end
            9'd43: begin half = G4; len = 1*UNIT; stac = 1; end
            9'd44: begin half = B3; len = 1*UNIT; stac = 1; end
            9'd45: begin half = B4; len = 1*UNIT; stac = 1; end
            9'd46: begin half = B3; len = 1*UNIT; stac = 1; end
            9'd47: begin half = G4; len = 1*UNIT; stac = 1; end
            9'd48: begin half = B3; len = 1*UNIT; stac = 1; end
            9'd49: begin half = E5; len = 2*UNIT; stac = 1; end
            9'd50: begin half = D5; len = 2*UNIT; stac = 1; end
            9'd51: begin half = B4; len = 4*UNIT; stac = 1; end
            9'd52: begin half = C4; len = 1*UNIT; stac = 1; end
            9'd53: begin half = G3; len = 1*UNIT; stac = 1; end
            9'd54: begin half = E4; len = 1*UNIT; stac = 1; end
            9'd55: begin half = G3; len = 1*UNIT; stac = 1; end
            9'd56: begin half = G4; len = 1*UNIT; stac = 1; end
            9'd57: begin half = G3; len = 1*UNIT; stac = 1; end
            9'd58: begin half = E4; len = 1*UNIT; stac = 1; end
            9'd59: begin half = G3; len = 1*UNIT; stac = 1; end
            9'd60: begin half = C5; len = 2*UNIT; stac = 1; end
            9'd61: begin half = B4; len = 2*UNIT; stac = 1; end
            9'd62: begin half = G4; len = 4*UNIT; stac = 1; end
            9'd63: begin half = A3; len = 1*UNIT; stac = 1; end
            9'd64: begin half = E3; len = 1*UNIT; stac = 1; end
            9'd65: begin half = C4; len = 1*UNIT; stac = 1; end
            9'd66: begin half = E3; len = 1*UNIT; stac = 1; end
            9'd67: begin half = E4; len = 1*UNIT; stac = 1; end
            9'd68: begin half = E3; len = 1*UNIT; stac = 1; end
            9'd69: begin half = C4; len = 1*UNIT; stac = 1; end
            9'd70: begin half = E3; len = 1*UNIT; stac = 1; end
            9'd71: begin half = A4; len = 2*UNIT; stac = 1; end
            9'd72: begin half = B4; len = 2*UNIT; stac = 1; end
            9'd73: begin half = C5; len = 4*UNIT; stac = 1; end
            9'd74: begin half = B2; len = 1*UNIT; stac = 1; end
            9'd75: begin half = B2; len = 1*UNIT; stac = 1; end
            9'd76: begin half = Ds4; len = 2*UNIT; stac = 1; end
            9'd77: begin half = Fs4; len = 2*UNIT; stac = 1; end
            9'd78: begin half = B4; len = 2*UNIT; stac = 1; end
            9'd79: begin half = B2; len = 1*UNIT; stac = 1; end
            9'd80: begin half = B2; len = 1*UNIT; stac = 1; end
            9'd81: begin half = Ds5; len = 2*UNIT; stac = 1; end
            9'd82: begin half = Fs5; len = 4*UNIT; stac = 1; end
            9'd83: begin half = E3; len = 1*UNIT; stac = 1; end
            9'd84: begin half = E3; len = 1*UNIT; stac = 1; end
            9'd85: begin half = E4; len = 2*UNIT; stac = 1; end
            9'd86: begin half = E3; len = 1*UNIT; stac = 1; end
            9'd87: begin half = E3; len = 1*UNIT; stac = 1; end
            9'd88: begin half = G4; len = 2*UNIT; stac = 1; end
            9'd89: begin half = E3; len = 1*UNIT; stac = 1; end
            9'd90: begin half = E3; len = 1*UNIT; stac = 1; end
            9'd91: begin half = B4; len = 2*UNIT; stac = 1; end
            9'd92: begin half = A4; len = 2*UNIT; stac = 1; end
            9'd93: begin half = G4; len = 2*UNIT; stac = 1; end
            9'd94: begin half = E3; len = 1*UNIT; stac = 1; end
            9'd95: begin half = E3; len = 1*UNIT; stac = 1; end
            9'd96: begin half = E4; len = 2*UNIT; stac = 1; end
            9'd97: begin half = E3; len = 1*UNIT; stac = 1; end
            9'd98: begin half = E3; len = 1*UNIT; stac = 1; end
            9'd99: begin half = G4; len = 2*UNIT; stac = 1; end
            9'd100: begin half = E3; len = 1*UNIT; stac = 1; end
            9'd101: begin half = E3; len = 1*UNIT; stac = 1; end
            9'd102: begin half = Fs4; len = 4*UNIT; stac = 1; end
            9'd103: begin half = Ds4; len = 2*UNIT; stac = 1; end
            9'd104: begin half = C3; len = 1*UNIT; stac = 1; end
            9'd105: begin half = C3; len = 1*UNIT; stac = 1; end
            9'd106: begin half = C4; len = 2*UNIT; stac = 1; end
            9'd107: begin half = C3; len = 1*UNIT; stac = 1; end
            9'd108: begin half = C3; len = 1*UNIT; stac = 1; end
            9'd109: begin half = E4; len = 2*UNIT; stac = 1; end
            9'd110: begin half = C3; len = 1*UNIT; stac = 1; end
            9'd111: begin half = C3; len = 1*UNIT; stac = 1; end
            9'd112: begin half = G4; len = 2*UNIT; stac = 1; end
            9'd113: begin half = C5; len = 4*UNIT; stac = 1; end
            9'd114: begin half = D3; len = 1*UNIT; stac = 1; end
            9'd115: begin half = D3; len = 1*UNIT; stac = 1; end
            9'd116: begin half = D4; len = 2*UNIT; stac = 1; end
            9'd117: begin half = D3; len = 1*UNIT; stac = 1; end
            9'd118: begin half = D3; len = 1*UNIT; stac = 1; end
            9'd119: begin half = Fs4; len = 2*UNIT; stac = 1; end
            9'd120: begin half = D3; len = 1*UNIT; stac = 1; end
            9'd121: begin half = D3; len = 1*UNIT; stac = 1; end
            9'd122: begin half = A4; len = 2*UNIT; stac = 1; end
            9'd123: begin half = D5; len = 4*UNIT; stac = 1; end
            9'd124: begin half = E4; len = 1*UNIT; stac = 1; end
            9'd125: begin half = B3; len = 1*UNIT; stac = 1; end
            9'd126: begin half = G4; len = 1*UNIT; stac = 1; end
            9'd127: begin half = B3; len = 1*UNIT; stac = 1; end
            9'd128: begin half = B4; len = 1*UNIT; stac = 1; end
            9'd129: begin half = B3; len = 1*UNIT; stac = 1; end
            9'd130: begin half = G4; len = 1*UNIT; stac = 1; end
            9'd131: begin half = B3; len = 1*UNIT; stac = 1; end
            9'd132: begin half = E5; len = 2*UNIT; stac = 1; end
            9'd133: begin half = D5; len = 2*UNIT; stac = 1; end
            9'd134: begin half = B4; len = 4*UNIT; stac = 1; end
            9'd135: begin half = C4; len = 1*UNIT; stac = 1; end
            9'd136: begin half = G3; len = 1*UNIT; stac = 1; end
            9'd137: begin half = E4; len = 1*UNIT; stac = 1; end
            9'd138: begin half = G3; len = 1*UNIT; stac = 1; end
            9'd139: begin half = G4; len = 1*UNIT; stac = 1; end
            9'd140: begin half = G3; len = 1*UNIT; stac = 1; end
            9'd141: begin half = E4; len = 1*UNIT; stac = 1; end
            9'd142: begin half = G3; len = 1*UNIT; stac = 1; end
            9'd143: begin half = C5; len = 2*UNIT; stac = 1; end
            9'd144: begin half = B4; len = 2*UNIT; stac = 1; end
            9'd145: begin half = G4; len = 4*UNIT; stac = 1; end
            9'd146: begin half = A3; len = 1*UNIT; stac = 1; end
            9'd147: begin half = E3; len = 1*UNIT; stac = 1; end
            9'd148: begin half = C4; len = 1*UNIT; stac = 1; end
            9'd149: begin half = E3; len = 1*UNIT; stac = 1; end
            9'd150: begin half = E4; len = 1*UNIT; stac = 1; end
            9'd151: begin half = E3; len = 1*UNIT; stac = 1; end
            9'd152: begin half = C4; len = 1*UNIT; stac = 1; end
            9'd153: begin half = E3; len = 1*UNIT; stac = 1; end
            9'd154: begin half = A4; len = 2*UNIT; stac = 1; end
            9'd155: begin half = B4; len = 2*UNIT; stac = 1; end
            9'd156: begin half = C5; len = 4*UNIT; stac = 1; end
            9'd157: begin half = B2; len = 1*UNIT; stac = 1; end
            9'd158: begin half = B2; len = 1*UNIT; stac = 1; end
            9'd159: begin half = Ds4; len = 2*UNIT; stac = 1; end
            9'd160: begin half = Fs4; len = 2*UNIT; stac = 1; end
            9'd161: begin half = B4; len = 2*UNIT; stac = 1; end
            9'd162: begin half = B2; len = 1*UNIT; stac = 1; end
            9'd163: begin half = B2; len = 1*UNIT; stac = 1; end
            9'd164: begin half = Ds5; len = 2*UNIT; stac = 1; end
            9'd165: begin half = Fs5; len = 4*UNIT; stac = 1; end
            9'd166: begin half = E3; len = 1*UNIT; stac = 1; end
            9'd167: begin half = E3; len = 1*UNIT; stac = 1; end
            9'd168: begin half = E4; len = 2*UNIT; stac = 1; end
            9'd169: begin half = E3; len = 1*UNIT; stac = 1; end
            9'd170: begin half = E3; len = 1*UNIT; stac = 1; end
            9'd171: begin half = G4; len = 2*UNIT; stac = 1; end
            9'd172: begin half = E3; len = 1*UNIT; stac = 1; end
            9'd173: begin half = E3; len = 1*UNIT; stac = 1; end
            9'd174: begin half = B4; len = 2*UNIT; stac = 1; end
            9'd175: begin half = A4; len = 2*UNIT; stac = 1; end
            9'd176: begin half = G4; len = 2*UNIT; stac = 1; end
            9'd177: begin half = E3; len = 1*UNIT; stac = 1; end
            9'd178: begin half = E3; len = 1*UNIT; stac = 1; end
            9'd179: begin half = E4; len = 2*UNIT; stac = 1; end
            9'd180: begin half = E3; len = 1*UNIT; stac = 1; end
            9'd181: begin half = E3; len = 1*UNIT; stac = 1; end
            9'd182: begin half = G4; len = 2*UNIT; stac = 1; end
            9'd183: begin half = E3; len = 1*UNIT; stac = 1; end
            9'd184: begin half = E3; len = 1*UNIT; stac = 1; end
            9'd185: begin half = Fs4; len = 4*UNIT; stac = 1; end
            9'd186: begin half = Ds4; len = 2*UNIT; stac = 1; end
            9'd187: begin half = C3; len = 1*UNIT; stac = 1; end
            9'd188: begin half = C3; len = 1*UNIT; stac = 1; end
            9'd189: begin half = C4; len = 2*UNIT; stac = 1; end
            9'd190: begin half = C3; len = 1*UNIT; stac = 1; end
            9'd191: begin half = C3; len = 1*UNIT; stac = 1; end
            9'd192: begin half = E4; len = 2*UNIT; stac = 1; end
            9'd193: begin half = C3; len = 1*UNIT; stac = 1; end
            9'd194: begin half = C3; len = 1*UNIT; stac = 1; end
            9'd195: begin half = G4; len = 2*UNIT; stac = 1; end
            9'd196: begin half = C5; len = 4*UNIT; stac = 1; end
            9'd197: begin half = D3; len = 1*UNIT; stac = 1; end
            9'd198: begin half = D3; len = 1*UNIT; stac = 1; end
            9'd199: begin half = D4; len = 2*UNIT; stac = 1; end
            9'd200: begin half = D3; len = 1*UNIT; stac = 1; end
            9'd201: begin half = D3; len = 1*UNIT; stac = 1; end
            9'd202: begin half = Fs4; len = 2*UNIT; stac = 1; end
            9'd203: begin half = D3; len = 1*UNIT; stac = 1; end
            9'd204: begin half = D3; len = 1*UNIT; stac = 1; end
            9'd205: begin half = A4; len = 2*UNIT; stac = 1; end
            9'd206: begin half = D5; len = 4*UNIT; stac = 1; end
            9'd207: begin half = E3; len = 2*UNIT; stac = 1; end
            9'd208: begin half = B3; len = 2*UNIT; stac = 1; end
            9'd209: begin half = E4; len = 2*UNIT; stac = 1; end
            9'd210: begin half = G4; len = 2*UNIT; stac = 1; end
            9'd211: begin half = B4; len = 2*UNIT; stac = 1; end
            9'd212: begin half = G4; len = 2*UNIT; stac = 1; end
            9'd213: begin half = E5; len = 4*UNIT; stac = 1; end
            9'd214: begin half = B2; len = 1*UNIT; stac = 1; end
            9'd215: begin half = B2; len = 1*UNIT; stac = 1; end
            9'd216: begin half = B3; len = 2*UNIT; stac = 1; end
            9'd217: begin half = Ds4; len = 2*UNIT; stac = 1; end
            9'd218: begin half = Fs4; len = 2*UNIT; stac = 1; end
            9'd219: begin half = B4; len = 2*UNIT; stac = 1; end
            9'd220: begin half = Ds5; len = 2*UNIT; stac = 1; end
            9'd221: begin half = B4; len = 4*UNIT; stac = 1; end
            9'd222: begin half = E3; len = 2*UNIT; stac = 1; end
            9'd223: begin half = B3; len = 2*UNIT; stac = 1; end
            9'd224: begin half = E4; len = 2*UNIT; stac = 1; end
            9'd225: begin half = G4; len = 2*UNIT; stac = 1; end
            9'd226: begin half = B4; len = 2*UNIT; stac = 1; end
            9'd227: begin half = G4; len = 2*UNIT; stac = 1; end
            9'd228: begin half = E5; len = 4*UNIT; stac = 1; end
            9'd229: begin half = B2; len = 1*UNIT; stac = 1; end
            9'd230: begin half = B2; len = 1*UNIT; stac = 1; end
            9'd231: begin half = B3; len = 2*UNIT; stac = 1; end
            9'd232: begin half = Ds4; len = 2*UNIT; stac = 1; end
            9'd233: begin half = Fs4; len = 2*UNIT; stac = 1; end
            9'd234: begin half = B4; len = 2*UNIT; stac = 1; end
            9'd235: begin half = Ds5; len = 2*UNIT; stac = 1; end
            9'd236: begin half = B4; len = 4*UNIT; stac = 1; end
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
