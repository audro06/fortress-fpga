// 주제가 (180 BPM, 약 67.7초, 중간 폭발음 + 저음 끝맺음): 타이틀·설정·게임 끝
//   start 펄스 = 한 번 연주, start 를 1로 두면 반복. rst = 1 이면 멈추고 처음으로.
module bgm_theme #(
    parameter integer CLK_HZ = 1_000_000
)(
    input      clk,
    input      rst,
    input      start,
    output reg busy,
    output reg piezo
);
    localparam UNIT = CLK_HZ / 12;   // 16분음표 83.3 ms
    localparam GAP  = CLK_HZ / 80;   // 음 사이 12.5 ms
    localparam LAST = 9'd381;
    localparam BOOM = 9'd250;      // 폭발음, 다음 항목은 정적

    localparam R  = 0;               // 쉼표
    localparam A2 = CLK_HZ/(2*110);
    localparam C3 = CLK_HZ/(2*131);
    localparam D3 = CLK_HZ/(2*147);
    localparam E3 = CLK_HZ/(2*165);
    localparam F3 = CLK_HZ/(2*175);
    localparam G3 = CLK_HZ/(2*196);
    localparam Gs3 = CLK_HZ/(2*208);
    localparam A3 = CLK_HZ/(2*220);
    localparam B3 = CLK_HZ/(2*247);
    localparam C4 = CLK_HZ/(2*262);
    localparam Cs4 = CLK_HZ/(2*277);
    localparam D4 = CLK_HZ/(2*294);
    localparam E4 = CLK_HZ/(2*330);
    localparam F4 = CLK_HZ/(2*349);
    localparam Fs4 = CLK_HZ/(2*370);
    localparam G4 = CLK_HZ/(2*392);
    localparam Gs4 = CLK_HZ/(2*415);
    localparam A4 = CLK_HZ/(2*440);
    localparam B4 = CLK_HZ/(2*494);
    localparam C5 = CLK_HZ/(2*523);
    localparam Cs5 = CLK_HZ/(2*554);
    localparam D5 = CLK_HZ/(2*587);
    localparam E5 = CLK_HZ/(2*659);

    reg [8:0]  idx;
    reg [31:0] half, len;
    reg        stac;                 // 1: 음 끝에 무음
    reg [31:0] tcnt, dcnt;

    always @(*) begin
        case (idx)
            9'd0: begin half = A3; len = 2*UNIT; stac = 1; end
            9'd1: begin half = A3; len = 1*UNIT; stac = 1; end
            9'd2: begin half = A3; len = 1*UNIT; stac = 1; end
            9'd3: begin half = E4; len = 2*UNIT; stac = 1; end
            9'd4: begin half = A3; len = 2*UNIT; stac = 1; end
            9'd5: begin half = A3; len = 2*UNIT; stac = 1; end
            9'd6: begin half = A3; len = 1*UNIT; stac = 1; end
            9'd7: begin half = A3; len = 1*UNIT; stac = 1; end
            9'd8: begin half = G4; len = 2*UNIT; stac = 1; end
            9'd9: begin half = E4; len = 2*UNIT; stac = 1; end
            9'd10: begin half = F3; len = 2*UNIT; stac = 1; end
            9'd11: begin half = F3; len = 1*UNIT; stac = 1; end
            9'd12: begin half = F3; len = 1*UNIT; stac = 1; end
            9'd13: begin half = C4; len = 2*UNIT; stac = 1; end
            9'd14: begin half = F3; len = 2*UNIT; stac = 1; end
            9'd15: begin half = G3; len = 2*UNIT; stac = 1; end
            9'd16: begin half = G3; len = 1*UNIT; stac = 1; end
            9'd17: begin half = G3; len = 1*UNIT; stac = 1; end
            9'd18: begin half = D4; len = 2*UNIT; stac = 1; end
            9'd19: begin half = B3; len = 2*UNIT; stac = 1; end
            9'd20: begin half = A3; len = 1*UNIT; stac = 1; end
            9'd21: begin half = A3; len = 1*UNIT; stac = 1; end
            9'd22: begin half = A4; len = 3*UNIT; stac = 1; end
            9'd23: begin half = A3; len = 1*UNIT; stac = 1; end
            9'd24: begin half = G4; len = 2*UNIT; stac = 1; end
            9'd25: begin half = A3; len = 2*UNIT; stac = 1; end
            9'd26: begin half = E4; len = 2*UNIT; stac = 1; end
            9'd27: begin half = A3; len = 2*UNIT; stac = 1; end
            9'd28: begin half = C4; len = 2*UNIT; stac = 1; end
            9'd29: begin half = F3; len = 1*UNIT; stac = 1; end
            9'd30: begin half = F3; len = 1*UNIT; stac = 1; end
            9'd31: begin half = D4; len = 3*UNIT; stac = 1; end
            9'd32: begin half = F3; len = 1*UNIT; stac = 1; end
            9'd33: begin half = E4; len = 2*UNIT; stac = 1; end
            9'd34: begin half = F3; len = 2*UNIT; stac = 1; end
            9'd35: begin half = F4; len = 4*UNIT; stac = 1; end
            9'd36: begin half = F3; len = 2*UNIT; stac = 1; end
            9'd37: begin half = G3; len = 1*UNIT; stac = 1; end
            9'd38: begin half = G3; len = 1*UNIT; stac = 1; end
            9'd39: begin half = G4; len = 3*UNIT; stac = 1; end
            9'd40: begin half = G3; len = 1*UNIT; stac = 1; end
            9'd41: begin half = F4; len = 2*UNIT; stac = 1; end
            9'd42: begin half = G3; len = 2*UNIT; stac = 1; end
            9'd43: begin half = D4; len = 2*UNIT; stac = 1; end
            9'd44: begin half = G3; len = 2*UNIT; stac = 1; end
            9'd45: begin half = B3; len = 2*UNIT; stac = 1; end
            9'd46: begin half = A3; len = 1*UNIT; stac = 1; end
            9'd47: begin half = A3; len = 1*UNIT; stac = 1; end
            9'd48: begin half = C4; len = 3*UNIT; stac = 1; end
            9'd49: begin half = A3; len = 1*UNIT; stac = 1; end
            9'd50: begin half = D4; len = 2*UNIT; stac = 1; end
            9'd51: begin half = A3; len = 2*UNIT; stac = 1; end
            9'd52: begin half = E4; len = 4*UNIT; stac = 1; end
            9'd53: begin half = A3; len = 2*UNIT; stac = 1; end
            9'd54: begin half = A3; len = 1*UNIT; stac = 1; end
            9'd55: begin half = A3; len = 1*UNIT; stac = 1; end
            9'd56: begin half = A4; len = 3*UNIT; stac = 1; end
            9'd57: begin half = A3; len = 1*UNIT; stac = 1; end
            9'd58: begin half = B4; len = 2*UNIT; stac = 1; end
            9'd59: begin half = A3; len = 2*UNIT; stac = 1; end
            9'd60: begin half = C5; len = 2*UNIT; stac = 1; end
            9'd61: begin half = A3; len = 2*UNIT; stac = 1; end
            9'd62: begin half = A4; len = 2*UNIT; stac = 1; end
            9'd63: begin half = E3; len = 1*UNIT; stac = 1; end
            9'd64: begin half = E3; len = 1*UNIT; stac = 1; end
            9'd65: begin half = B4; len = 3*UNIT; stac = 1; end
            9'd66: begin half = E3; len = 1*UNIT; stac = 1; end
            9'd67: begin half = Gs4; len = 2*UNIT; stac = 1; end
            9'd68: begin half = E3; len = 2*UNIT; stac = 1; end
            9'd69: begin half = E4; len = 2*UNIT; stac = 1; end
            9'd70: begin half = E3; len = 2*UNIT; stac = 1; end
            9'd71: begin half = B4; len = 2*UNIT; stac = 1; end
            9'd72: begin half = D3; len = 2*UNIT; stac = 1; end
            9'd73: begin half = D3; len = 2*UNIT; stac = 1; end
            9'd74: begin half = A3; len = 2*UNIT; stac = 1; end
            9'd75: begin half = D3; len = 2*UNIT; stac = 1; end
            9'd76: begin half = D4; len = 4*UNIT; stac = 1; end
            9'd77: begin half = F4; len = 4*UNIT; stac = 1; end
            9'd78: begin half = D3; len = 2*UNIT; stac = 1; end
            9'd79: begin half = D3; len = 2*UNIT; stac = 1; end
            9'd80: begin half = A3; len = 2*UNIT; stac = 1; end
            9'd81: begin half = D3; len = 2*UNIT; stac = 1; end
            9'd82: begin half = E4; len = 4*UNIT; stac = 1; end
            9'd83: begin half = D4; len = 4*UNIT; stac = 1; end
            9'd84: begin half = C3; len = 2*UNIT; stac = 1; end
            9'd85: begin half = C3; len = 2*UNIT; stac = 1; end
            9'd86: begin half = G3; len = 2*UNIT; stac = 1; end
            9'd87: begin half = C3; len = 2*UNIT; stac = 1; end
            9'd88: begin half = C4; len = 4*UNIT; stac = 1; end
            9'd89: begin half = E4; len = 4*UNIT; stac = 1; end
            9'd90: begin half = C3; len = 2*UNIT; stac = 1; end
            9'd91: begin half = C3; len = 2*UNIT; stac = 1; end
            9'd92: begin half = G3; len = 2*UNIT; stac = 1; end
            9'd93: begin half = C3; len = 2*UNIT; stac = 1; end
            9'd94: begin half = G4; len = 4*UNIT; stac = 1; end
            9'd95: begin half = E4; len = 4*UNIT; stac = 1; end
            9'd96: begin half = F3; len = 2*UNIT; stac = 1; end
            9'd97: begin half = F3; len = 2*UNIT; stac = 1; end
            9'd98: begin half = C4; len = 2*UNIT; stac = 1; end
            9'd99: begin half = F3; len = 2*UNIT; stac = 1; end
            9'd100: begin half = A4; len = 4*UNIT; stac = 1; end
            9'd101: begin half = F4; len = 4*UNIT; stac = 1; end
            9'd102: begin half = G3; len = 2*UNIT; stac = 1; end
            9'd103: begin half = G3; len = 2*UNIT; stac = 1; end
            9'd104: begin half = D4; len = 2*UNIT; stac = 1; end
            9'd105: begin half = G3; len = 2*UNIT; stac = 1; end
            9'd106: begin half = B4; len = 4*UNIT; stac = 1; end
            9'd107: begin half = G4; len = 4*UNIT; stac = 1; end
            9'd108: begin half = E3; len = 2*UNIT; stac = 1; end
            9'd109: begin half = E3; len = 2*UNIT; stac = 1; end
            9'd110: begin half = B3; len = 2*UNIT; stac = 1; end
            9'd111: begin half = E3; len = 2*UNIT; stac = 1; end
            9'd112: begin half = Gs4; len = 4*UNIT; stac = 1; end
            9'd113: begin half = B4; len = 4*UNIT; stac = 1; end
            9'd114: begin half = E3; len = 1*UNIT; stac = 1; end
            9'd115: begin half = E3; len = 1*UNIT; stac = 1; end
            9'd116: begin half = E3; len = 1*UNIT; stac = 1; end
            9'd117: begin half = E3; len = 1*UNIT; stac = 1; end
            9'd118: begin half = Gs3; len = 1*UNIT; stac = 1; end
            9'd119: begin half = Gs3; len = 1*UNIT; stac = 1; end
            9'd120: begin half = Gs3; len = 1*UNIT; stac = 1; end
            9'd121: begin half = Gs3; len = 1*UNIT; stac = 1; end
            9'd122: begin half = B3; len = 1*UNIT; stac = 1; end
            9'd123: begin half = B3; len = 1*UNIT; stac = 1; end
            9'd124: begin half = B3; len = 1*UNIT; stac = 1; end
            9'd125: begin half = B3; len = 1*UNIT; stac = 1; end
            9'd126: begin half = E4; len = 1*UNIT; stac = 1; end
            9'd127: begin half = Gs4; len = 1*UNIT; stac = 1; end
            9'd128: begin half = B4; len = 1*UNIT; stac = 1; end
            9'd129: begin half = E5; len = 1*UNIT; stac = 1; end
            9'd130: begin half = A3; len = 1*UNIT; stac = 1; end
            9'd131: begin half = A3; len = 1*UNIT; stac = 1; end
            9'd132: begin half = A4; len = 3*UNIT; stac = 1; end
            9'd133: begin half = A3; len = 1*UNIT; stac = 1; end
            9'd134: begin half = G4; len = 2*UNIT; stac = 1; end
            9'd135: begin half = A3; len = 2*UNIT; stac = 1; end
            9'd136: begin half = E4; len = 2*UNIT; stac = 1; end
            9'd137: begin half = A3; len = 2*UNIT; stac = 1; end
            9'd138: begin half = C4; len = 2*UNIT; stac = 1; end
            9'd139: begin half = F3; len = 1*UNIT; stac = 1; end
            9'd140: begin half = F3; len = 1*UNIT; stac = 1; end
            9'd141: begin half = D4; len = 3*UNIT; stac = 1; end
            9'd142: begin half = F3; len = 1*UNIT; stac = 1; end
            9'd143: begin half = E4; len = 2*UNIT; stac = 1; end
            9'd144: begin half = F3; len = 2*UNIT; stac = 1; end
            9'd145: begin half = F4; len = 4*UNIT; stac = 1; end
            9'd146: begin half = F3; len = 2*UNIT; stac = 1; end
            9'd147: begin half = G3; len = 1*UNIT; stac = 1; end
            9'd148: begin half = G3; len = 1*UNIT; stac = 1; end
            9'd149: begin half = G4; len = 3*UNIT; stac = 1; end
            9'd150: begin half = G3; len = 1*UNIT; stac = 1; end
            9'd151: begin half = F4; len = 2*UNIT; stac = 1; end
            9'd152: begin half = G3; len = 2*UNIT; stac = 1; end
            9'd153: begin half = D4; len = 2*UNIT; stac = 1; end
            9'd154: begin half = G3; len = 2*UNIT; stac = 1; end
            9'd155: begin half = B3; len = 2*UNIT; stac = 1; end
            9'd156: begin half = A3; len = 1*UNIT; stac = 1; end
            9'd157: begin half = A3; len = 1*UNIT; stac = 1; end
            9'd158: begin half = C4; len = 3*UNIT; stac = 1; end
            9'd159: begin half = A3; len = 1*UNIT; stac = 1; end
            9'd160: begin half = D4; len = 2*UNIT; stac = 1; end
            9'd161: begin half = A3; len = 2*UNIT; stac = 1; end
            9'd162: begin half = E4; len = 4*UNIT; stac = 1; end
            9'd163: begin half = A3; len = 2*UNIT; stac = 1; end
            9'd164: begin half = A3; len = 1*UNIT; stac = 1; end
            9'd165: begin half = A3; len = 1*UNIT; stac = 1; end
            9'd166: begin half = A4; len = 3*UNIT; stac = 1; end
            9'd167: begin half = A3; len = 1*UNIT; stac = 1; end
            9'd168: begin half = B4; len = 2*UNIT; stac = 1; end
            9'd169: begin half = A3; len = 2*UNIT; stac = 1; end
            9'd170: begin half = C5; len = 2*UNIT; stac = 1; end
            9'd171: begin half = A3; len = 2*UNIT; stac = 1; end
            9'd172: begin half = A4; len = 2*UNIT; stac = 1; end
            9'd173: begin half = E3; len = 1*UNIT; stac = 1; end
            9'd174: begin half = E3; len = 1*UNIT; stac = 1; end
            9'd175: begin half = B4; len = 3*UNIT; stac = 1; end
            9'd176: begin half = E3; len = 1*UNIT; stac = 1; end
            9'd177: begin half = Gs4; len = 2*UNIT; stac = 1; end
            9'd178: begin half = E3; len = 2*UNIT; stac = 1; end
            9'd179: begin half = E4; len = 2*UNIT; stac = 1; end
            9'd180: begin half = E3; len = 2*UNIT; stac = 1; end
            9'd181: begin half = B4; len = 2*UNIT; stac = 1; end
            9'd182: begin half = A3; len = 1*UNIT; stac = 1; end
            9'd183: begin half = A4; len = 1*UNIT; stac = 1; end
            9'd184: begin half = A3; len = 1*UNIT; stac = 1; end
            9'd185: begin half = C5; len = 1*UNIT; stac = 1; end
            9'd186: begin half = A3; len = 2*UNIT; stac = 1; end
            9'd187: begin half = E5; len = 4*UNIT; stac = 1; end
            9'd188: begin half = A3; len = 2*UNIT; stac = 1; end
            9'd189: begin half = D5; len = 2*UNIT; stac = 1; end
            9'd190: begin half = C5; len = 2*UNIT; stac = 1; end
            9'd191: begin half = F3; len = 1*UNIT; stac = 1; end
            9'd192: begin half = F4; len = 1*UNIT; stac = 1; end
            9'd193: begin half = F3; len = 1*UNIT; stac = 1; end
            9'd194: begin half = A4; len = 1*UNIT; stac = 1; end
            9'd195: begin half = F3; len = 2*UNIT; stac = 1; end
            9'd196: begin half = C5; len = 4*UNIT; stac = 1; end
            9'd197: begin half = F3; len = 2*UNIT; stac = 1; end
            9'd198: begin half = B4; len = 2*UNIT; stac = 1; end
            9'd199: begin half = A4; len = 2*UNIT; stac = 1; end
            9'd200: begin half = G3; len = 1*UNIT; stac = 1; end
            9'd201: begin half = G4; len = 1*UNIT; stac = 1; end
            9'd202: begin half = G3; len = 1*UNIT; stac = 1; end
            9'd203: begin half = B4; len = 1*UNIT; stac = 1; end
            9'd204: begin half = G3; len = 2*UNIT; stac = 1; end
            9'd205: begin half = D5; len = 4*UNIT; stac = 1; end
            9'd206: begin half = G3; len = 2*UNIT; stac = 1; end
            9'd207: begin half = C5; len = 2*UNIT; stac = 1; end
            9'd208: begin half = B4; len = 2*UNIT; stac = 1; end
            9'd209: begin half = C3; len = 1*UNIT; stac = 1; end
            9'd210: begin half = C4; len = 1*UNIT; stac = 1; end
            9'd211: begin half = C3; len = 1*UNIT; stac = 1; end
            9'd212: begin half = E4; len = 1*UNIT; stac = 1; end
            9'd213: begin half = C3; len = 2*UNIT; stac = 1; end
            9'd214: begin half = G4; len = 4*UNIT; stac = 1; end
            9'd215: begin half = C3; len = 2*UNIT; stac = 1; end
            9'd216: begin half = C5; len = 4*UNIT; stac = 1; end
            9'd217: begin half = D3; len = 1*UNIT; stac = 1; end
            9'd218: begin half = D4; len = 1*UNIT; stac = 1; end
            9'd219: begin half = D3; len = 1*UNIT; stac = 1; end
            9'd220: begin half = F4; len = 1*UNIT; stac = 1; end
            9'd221: begin half = D3; len = 2*UNIT; stac = 1; end
            9'd222: begin half = A4; len = 4*UNIT; stac = 1; end
            9'd223: begin half = D3; len = 2*UNIT; stac = 1; end
            9'd224: begin half = D5; len = 4*UNIT; stac = 1; end
            9'd225: begin half = A3; len = 1*UNIT; stac = 1; end
            9'd226: begin half = A4; len = 1*UNIT; stac = 1; end
            9'd227: begin half = A3; len = 1*UNIT; stac = 1; end
            9'd228: begin half = C5; len = 1*UNIT; stac = 1; end
            9'd229: begin half = A3; len = 2*UNIT; stac = 1; end
            9'd230: begin half = E5; len = 4*UNIT; stac = 1; end
            9'd231: begin half = A3; len = 2*UNIT; stac = 1; end
            9'd232: begin half = C5; len = 4*UNIT; stac = 1; end
            9'd233: begin half = E3; len = 1*UNIT; stac = 1; end
            9'd234: begin half = E4; len = 1*UNIT; stac = 1; end
            9'd235: begin half = E3; len = 1*UNIT; stac = 1; end
            9'd236: begin half = Gs4; len = 1*UNIT; stac = 1; end
            9'd237: begin half = E3; len = 2*UNIT; stac = 1; end
            9'd238: begin half = B4; len = 4*UNIT; stac = 1; end
            9'd239: begin half = E3; len = 2*UNIT; stac = 1; end
            9'd240: begin half = E5; len = 4*UNIT; stac = 1; end
            9'd241: begin half = E3; len = 2*UNIT; stac = 1; end
            9'd242: begin half = B4; len = 2*UNIT; stac = 1; end
            9'd243: begin half = E3; len = 2*UNIT; stac = 1; end
            9'd244: begin half = Gs4; len = 2*UNIT; stac = 1; end
            9'd245: begin half = E3; len = 1*UNIT; stac = 1; end
            9'd246: begin half = E3; len = 1*UNIT; stac = 1; end
            9'd247: begin half = Gs4; len = 2*UNIT; stac = 1; end
            9'd248: begin half = B4; len = 2*UNIT; stac = 1; end
            9'd249: begin half = E5; len = 2*UNIT; stac = 1; end
            9'd250: begin half = A2; len = 15*UNIT; stac = 1; end
            9'd251: begin half = A2; len = 18*UNIT; stac = 1; end
            9'd252: begin half = A3; len = 2*UNIT; stac = 1; end
            9'd253: begin half = A3; len = 1*UNIT; stac = 1; end
            9'd254: begin half = A3; len = 1*UNIT; stac = 1; end
            9'd255: begin half = E4; len = 2*UNIT; stac = 1; end
            9'd256: begin half = A3; len = 2*UNIT; stac = 1; end
            9'd257: begin half = A3; len = 2*UNIT; stac = 1; end
            9'd258: begin half = A3; len = 1*UNIT; stac = 1; end
            9'd259: begin half = A3; len = 1*UNIT; stac = 1; end
            9'd260: begin half = G4; len = 2*UNIT; stac = 1; end
            9'd261: begin half = E4; len = 2*UNIT; stac = 1; end
            9'd262: begin half = F3; len = 2*UNIT; stac = 1; end
            9'd263: begin half = F3; len = 1*UNIT; stac = 1; end
            9'd264: begin half = F3; len = 1*UNIT; stac = 1; end
            9'd265: begin half = C4; len = 2*UNIT; stac = 1; end
            9'd266: begin half = F3; len = 2*UNIT; stac = 1; end
            9'd267: begin half = G3; len = 2*UNIT; stac = 1; end
            9'd268: begin half = G3; len = 1*UNIT; stac = 1; end
            9'd269: begin half = G3; len = 1*UNIT; stac = 1; end
            9'd270: begin half = D4; len = 2*UNIT; stac = 1; end
            9'd271: begin half = B3; len = 2*UNIT; stac = 1; end
            9'd272: begin half = A3; len = 1*UNIT; stac = 1; end
            9'd273: begin half = A3; len = 1*UNIT; stac = 1; end
            9'd274: begin half = A4; len = 3*UNIT; stac = 1; end
            9'd275: begin half = A3; len = 1*UNIT; stac = 1; end
            9'd276: begin half = G4; len = 2*UNIT; stac = 1; end
            9'd277: begin half = A3; len = 2*UNIT; stac = 1; end
            9'd278: begin half = E4; len = 2*UNIT; stac = 1; end
            9'd279: begin half = A3; len = 2*UNIT; stac = 1; end
            9'd280: begin half = C4; len = 2*UNIT; stac = 1; end
            9'd281: begin half = F3; len = 1*UNIT; stac = 1; end
            9'd282: begin half = F3; len = 1*UNIT; stac = 1; end
            9'd283: begin half = D4; len = 3*UNIT; stac = 1; end
            9'd284: begin half = F3; len = 1*UNIT; stac = 1; end
            9'd285: begin half = E4; len = 2*UNIT; stac = 1; end
            9'd286: begin half = F3; len = 2*UNIT; stac = 1; end
            9'd287: begin half = F4; len = 4*UNIT; stac = 1; end
            9'd288: begin half = F3; len = 2*UNIT; stac = 1; end
            9'd289: begin half = G3; len = 1*UNIT; stac = 1; end
            9'd290: begin half = G3; len = 1*UNIT; stac = 1; end
            9'd291: begin half = G4; len = 3*UNIT; stac = 1; end
            9'd292: begin half = G3; len = 1*UNIT; stac = 1; end
            9'd293: begin half = F4; len = 2*UNIT; stac = 1; end
            9'd294: begin half = G3; len = 2*UNIT; stac = 1; end
            9'd295: begin half = D4; len = 2*UNIT; stac = 1; end
            9'd296: begin half = G3; len = 2*UNIT; stac = 1; end
            9'd297: begin half = B3; len = 2*UNIT; stac = 1; end
            9'd298: begin half = A3; len = 1*UNIT; stac = 1; end
            9'd299: begin half = A3; len = 1*UNIT; stac = 1; end
            9'd300: begin half = C4; len = 3*UNIT; stac = 1; end
            9'd301: begin half = A3; len = 1*UNIT; stac = 1; end
            9'd302: begin half = D4; len = 2*UNIT; stac = 1; end
            9'd303: begin half = A3; len = 2*UNIT; stac = 1; end
            9'd304: begin half = E4; len = 4*UNIT; stac = 1; end
            9'd305: begin half = A3; len = 2*UNIT; stac = 1; end
            9'd306: begin half = A3; len = 1*UNIT; stac = 1; end
            9'd307: begin half = A3; len = 1*UNIT; stac = 1; end
            9'd308: begin half = A4; len = 3*UNIT; stac = 1; end
            9'd309: begin half = A3; len = 1*UNIT; stac = 1; end
            9'd310: begin half = B4; len = 2*UNIT; stac = 1; end
            9'd311: begin half = A3; len = 2*UNIT; stac = 1; end
            9'd312: begin half = C5; len = 2*UNIT; stac = 1; end
            9'd313: begin half = A3; len = 2*UNIT; stac = 1; end
            9'd314: begin half = A4; len = 2*UNIT; stac = 1; end
            9'd315: begin half = E3; len = 1*UNIT; stac = 1; end
            9'd316: begin half = E3; len = 1*UNIT; stac = 1; end
            9'd317: begin half = B4; len = 3*UNIT; stac = 1; end
            9'd318: begin half = E3; len = 1*UNIT; stac = 1; end
            9'd319: begin half = Gs4; len = 2*UNIT; stac = 1; end
            9'd320: begin half = E3; len = 2*UNIT; stac = 1; end
            9'd321: begin half = E4; len = 2*UNIT; stac = 1; end
            9'd322: begin half = E3; len = 2*UNIT; stac = 1; end
            9'd323: begin half = B4; len = 2*UNIT; stac = 1; end
            9'd324: begin half = A3; len = 2*UNIT; stac = 1; end
            9'd325: begin half = E4; len = 2*UNIT; stac = 1; end
            9'd326: begin half = A4; len = 2*UNIT; stac = 1; end
            9'd327: begin half = E4; len = 2*UNIT; stac = 1; end
            9'd328: begin half = Cs4; len = 2*UNIT; stac = 1; end
            9'd329: begin half = E4; len = 2*UNIT; stac = 1; end
            9'd330: begin half = A4; len = 2*UNIT; stac = 1; end
            9'd331: begin half = Cs5; len = 2*UNIT; stac = 1; end
            9'd332: begin half = D3; len = 2*UNIT; stac = 1; end
            9'd333: begin half = A3; len = 2*UNIT; stac = 1; end
            9'd334: begin half = D4; len = 2*UNIT; stac = 1; end
            9'd335: begin half = Fs4; len = 2*UNIT; stac = 1; end
            9'd336: begin half = A4; len = 2*UNIT; stac = 1; end
            9'd337: begin half = Fs4; len = 2*UNIT; stac = 1; end
            9'd338: begin half = D5; len = 4*UNIT; stac = 1; end
            9'd339: begin half = A3; len = 2*UNIT; stac = 1; end
            9'd340: begin half = Cs4; len = 2*UNIT; stac = 1; end
            9'd341: begin half = E4; len = 2*UNIT; stac = 1; end
            9'd342: begin half = A4; len = 2*UNIT; stac = 1; end
            9'd343: begin half = Cs5; len = 4*UNIT; stac = 1; end
            9'd344: begin half = E5; len = 4*UNIT; stac = 1; end
            9'd345: begin half = E3; len = 2*UNIT; stac = 1; end
            9'd346: begin half = B3; len = 2*UNIT; stac = 1; end
            9'd347: begin half = E4; len = 2*UNIT; stac = 1; end
            9'd348: begin half = Gs4; len = 2*UNIT; stac = 1; end
            9'd349: begin half = B4; len = 4*UNIT; stac = 1; end
            9'd350: begin half = E5; len = 4*UNIT; stac = 1; end
            9'd351: begin half = A3; len = 1*UNIT; stac = 1; end
            9'd352: begin half = A3; len = 1*UNIT; stac = 1; end
            9'd353: begin half = A4; len = 2*UNIT; stac = 1; end
            9'd354: begin half = A3; len = 1*UNIT; stac = 1; end
            9'd355: begin half = A3; len = 1*UNIT; stac = 1; end
            9'd356: begin half = Cs5; len = 2*UNIT; stac = 1; end
            9'd357: begin half = A3; len = 1*UNIT; stac = 1; end
            9'd358: begin half = A3; len = 1*UNIT; stac = 1; end
            9'd359: begin half = E5; len = 2*UNIT; stac = 1; end
            9'd360: begin half = A3; len = 1*UNIT; stac = 1; end
            9'd361: begin half = A3; len = 1*UNIT; stac = 1; end
            9'd362: begin half = Cs5; len = 2*UNIT; stac = 1; end
            9'd363: begin half = E3; len = 1*UNIT; stac = 1; end
            9'd364: begin half = E3; len = 1*UNIT; stac = 1; end
            9'd365: begin half = E4; len = 2*UNIT; stac = 1; end
            9'd366: begin half = Gs4; len = 2*UNIT; stac = 1; end
            9'd367: begin half = B4; len = 2*UNIT; stac = 1; end
            9'd368: begin half = E5; len = 8*UNIT; stac = 1; end
            9'd369: begin half = A3; len = 1*UNIT; stac = 1; end
            9'd370: begin half = A3; len = 1*UNIT; stac = 1; end
            9'd371: begin half = A3; len = 2*UNIT; stac = 1; end
            9'd372: begin half = E3; len = 2*UNIT; stac = 1; end
            9'd373: begin half = A3; len = 2*UNIT; stac = 1; end
            9'd374: begin half = A2; len = 8*UNIT; stac = 1; end
            // 끝맺음: 븜-  븜븜  븜----
            9'd375: begin half = R; len = 4*UNIT; stac = 1; end
            9'd376: begin half = A2; len = 12*UNIT; stac = 1; end
            9'd377: begin half = R; len = 3*UNIT; stac = 1; end
            9'd378: begin half = A2; len = 3*UNIT; stac = 1; end
            9'd379: begin half = A2; len = 3*UNIT; stac = 1; end
            9'd380: begin half = R; len = 4*UNIT; stac = 1; end
            9'd381: begin half = A2; len = 30*UNIT; stac = 1; end
            default: begin half = A2; len = UNIT; stac = 1; end
        endcase
    end

    // 폭발음: 불규칙한 반주기(LFSR) + 점점 낮아지는 음높이 (1MHz 클럭 기준 값)
    wire boom  = (idx == BOOM);
    wire quiet = (idx == BOOM + 1);
    reg [15:0] lfsr;
    reg [31:0] nhalf;

    always @(posedge clk) begin
        if (rst || !busy || !boom) begin
            lfsr <= 16'hACE1; nhalf <= 0;
        end else if (tcnt >= nhalf) begin
            lfsr  <= {lfsr[14:0], lfsr[15] ^ lfsr[13] ^ lfsr[12] ^ lfsr[10]};
            nhalf <= 60 + (dcnt >> 11) + lfsr[9:0];
        end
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
            if (boom) begin
                if (tcnt >= nhalf) begin
                    piezo <= ~piezo; tcnt <= 0;
                end else
                    tcnt <= tcnt + 1;
            end else if (quiet || half == 0 || (stac && dcnt >= len - GAP)) begin
                piezo <= 0; tcnt <= 0;
            end else if (tcnt >= half - 1) begin
                piezo <= ~piezo; tcnt <= 0;
            end else
                tcnt <= tcnt + 1;
        end
    end
endmodule
