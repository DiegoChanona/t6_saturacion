module adder_sat#(
  parameter int WIDTH = 32
) (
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

logic [WIDTH-1:0] result_sum;
logic cout;

ppa #(
    .WIDTH(WIDTH)
) u_ppa (
    .srca(srca),
    .srcb(srcb),
    .cin(cin),
    .is_signed(is_signed),
    .cout(cout),
    .result(result_sum)
);

logic [WIDTH:0] sum_extended;
assign sum_extended = {cout, result_sum}; // Extend the result to check for overflow
logic sat_hi;
logic sat_lo;

assign sat_hi = sat_to_max && (is_signed ? ($signed(sum_extended) > $signed(max_sat_value))
                                         : (sum_extended > max_sat_value));
assign sat_lo = sat_to_min && (is_signed ? ($signed(sum_extended) < $signed(min_sat_value))
                                         : (sum_extended < min_sat_value));

assign result = sat_hi ? max_sat_value :
                sat_lo ? min_sat_value :
                result_sum;


endmodule

