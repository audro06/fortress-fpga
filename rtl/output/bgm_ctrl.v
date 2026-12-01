// 배경음악 선택기: 게임 상태와 체력을 보고 세 곡 중 하나를 틀어요
//   타이틀·설정 : 주제가 반복
//   게임 중     : 조준 BGM 반복, 한쪽 체력이 LOW_HP 이하면 위기 BGM 반복
//   게임 끝     : 승패 효과음이 끝난 뒤 주제가를 한 번
//   곡이 바뀌면 처음부터 연주해요. 효과음과 겹칠 때의 우선순위는 fortress_top 에서 정해요.
module bgm_ctrl #(
    parameter integer CLK_HZ = 1_000_000,
    parameter integer LOW_HP = 20
) (
    input  wire       clk,
    input  wire       rst,
    input  wire [3:0] st,
    input  wire [7:0] hp0,
    input  wire [7:0] hp1,
    input  wire       sfx_active,
    output wire       piezo
);
    `include "params.vh"

    localparam [1:0] M_TITLE = 2'd0, M_END = 2'd1, M_AIM = 2'd2, M_CRISIS = 2'd3;

    wire low = (hp0 <= LOW_HP) || (hp1 <= LOW_HP);
    wire [1:0] mode = (st == ST_TITLE || st == ST_SETUP) ? M_TITLE
                    : (st == ST_OVER) ? M_END
                    : low ? M_CRISIS : M_AIM;

    reg [1:0] mode_q;
    reg       pend;                  // 새 곡을 아직 시작하지 않음
    wire      changed = (mode != mode_q);
    // 게임 끝 곡은 효과음이 끝나기를 기다렸다가 한 번만, 나머지는 계속 1 (반복)
    wire      go = pend ? !(mode == M_END && sfx_active) : (mode != M_END);

    always @(posedge clk) begin
        if (rst) begin
            mode_q <= M_TITLE; pend <= 1'b1;
        end else begin
            mode_q <= mode;
            if (changed)  pend <= 1'b1;
            else if (go)  pend <= 1'b0;
        end
    end

    wire sel_theme  = (mode == M_TITLE) || (mode == M_END);
    wire sel_aim    = (mode == M_AIM);
    wire sel_crisis = (mode == M_CRISIS);

    wire busy_theme, busy_aim, busy_crisis;
    wire p_theme, p_aim, p_crisis;

    bgm_theme #(.CLK_HZ(CLK_HZ)) u_theme (
        .clk(clk), .rst(rst || changed || !sel_theme), .start(go && sel_theme), .busy(busy_theme), .piezo(p_theme)
    );
    bgm_aim #(.CLK_HZ(CLK_HZ)) u_aim (
        .clk(clk), .rst(rst || changed || !sel_aim), .start(go && sel_aim), .busy(busy_aim), .piezo(p_aim)
    );
    bgm_crisis #(.CLK_HZ(CLK_HZ)) u_crisis (
        .clk(clk), .rst(rst || changed || !sel_crisis), .start(go && sel_crisis), .busy(busy_crisis), .piezo(p_crisis)
    );

    assign piezo = sel_theme ? p_theme : sel_aim ? p_aim : p_crisis;
endmodule
