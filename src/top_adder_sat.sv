module top_adder_sat #(
  parameter int WIDTH = 128
) (
  input logic clk,
  input  logic [WIDTH-1:0] srca,
  input  logic [WIDTH-1:0] srcb,
  input  logic                         sat_to_max,      // Indicates if saturate to max value is enabled
  input  logic [WIDTH-1:0] max_sat_value, // Max value to saturate result, should be > min_sat_value
  input  logic                        sat_to_min,       // Indicates if saturate to min value is enabled
  input  logic [WIDTH-1:0] min_sat_value, // Min value to saturate result, should be < max_sat_value
  input  logic                         cin,
  input  logic                           is_signed,
  
  output logic [WIDTH-1:0] result
);

logic [WIDTH-1:0] srca_reg;
logic [WIDTH-1:0] srcb_reg;
logic             sat_to_max_reg;
logic [WIDTH-1:0] max_sat_value_reg;
logic             sat_to_min_reg;
logic [WIDTH-1:0] min_sat_value_reg;
logic             cin_reg;
logic             is_signed_reg;
logic [WIDTH-1:0] result_reg;

always_ff @(posedge clk) begin
    srca_reg <= srca;
    srcb_reg <= srcb;
    sat_to_max_reg <= sat_to_max;
    max_sat_value_reg <= max_sat_value;
    sat_to_min_reg <= sat_to_min;
    min_sat_value_reg <= min_sat_value;
    cin_reg <= cin;
    is_signed_reg <= is_signed;

end


adder_sat #(
    .WIDTH(WIDTH)
) u_adder_sat (
    .srca(srca_reg),
    .srcb(srcb_reg),
    .sat_to_max(sat_to_max_reg),
    .max_sat_value(max_sat_value_reg),
    .sat_to_min(sat_to_min_reg),
    .min_sat_value(min_sat_value_reg),
    .cin(cin_reg),
    .is_signed(is_signed_reg),
    .result(result_reg)
);


always_ff @(posedge clk) begin
    result <= result_reg;
end


endmodule
