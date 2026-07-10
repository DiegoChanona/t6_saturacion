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
logic             cout;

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

// Bit de guarda dependiente del modo:
//   unsigned -> carry-out (extension con ceros)
//   signed   -> srca[MSB] ^ srcb[MSB] ^ cout (extension de signo)
logic guard;
assign guard = is_signed ? (srca[WIDTH-1] ^ srcb[WIDTH-1] ^ cout) : cout;

// Suma con bit de guarda: {guard, result_sum} == srca+srcb+cin extendido a WIDTH+1 bits
logic [WIDTH:0] sum_ext;
assign sum_ext = {guard, result_sum};

// Flags de saturacion: comparacion con signo cuando is_signed=1, sin signo si no.
logic sat_hi;
logic sat_lo;

assign sat_hi = sat_to_max && (is_signed ? ($signed(sum_ext)   > $signed(max_sat_value))
                                         : ($unsigned(sum_ext) > $unsigned(max_sat_value)));
assign sat_lo = sat_to_min && (is_signed ? ($signed(sum_ext)   < $signed(min_sat_value))
                                         : ($unsigned(sum_ext) < $unsigned(min_sat_value)));

assign result = sat_hi ? max_sat_value :
                sat_lo ? min_sat_value :
                result_sum;


endmodule

