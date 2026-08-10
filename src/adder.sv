// Versión Comportacional  
module adderB (
    input  logic [3:0] a,
    input  logic [3:0] b,
    output logic [4:0] sum
);
    always_comb begin
        sum = a + b;
    end
endmodule

// Versión estructural
// =====================================================
// Full Adder de 1 BIT — modelado dataflow (assign)
// Ecuaciones SIN simplificar (suma de minterms directa
// de la tabla de verdad)
// Este módulo representa UN SOLO BIT de suma.
// Para sumar 3 bits, se instancia este módulo 3 veces
// en cascada, conectando el cout de un bit al cin.
// =====================================================
module adder_1bit (
    input  logic a,
    input  logic b,
    input  logic cin,
    output logic sum,
    output logic cout
);

    // sum = 1 en los casos: A'B'Cin, A'BCin', AB'Cin', ABCin
    assign sum  = (~a &  ~b &  cin) |
                  (~a &   b & ~cin) |
                  ( a &  ~b & ~cin) |
                  ( a &   b &  cin);

    // cout = 1 en los casos: A'BCin, AB'Cin, ABCin', ABCin
    assign cout = (~a &  b &  cin) |
                  ( a & ~b &  cin) |
                  ( a &  b & ~cin) |
                  ( a &  b &  cin);

endmodule
module adder( // Adder de 3 bits
    input  logic [2:0] a,
    input  logic [2:0] b,
    input  logic      cin,
    output logic [3:0] sum,
    output logic       cout
);

    logic c1, c2; // acarreos internos entre bits

    adder_1bit fa0 (.a(a[0]), .b(b[0]), .cin(cin), .sum(sum[0]), .cout(c1));
    adder_1bit fa1 (.a(a[1]), .b(b[1]), .cin(c1),  .sum(sum[1]), .cout(c2));
    adder_1bit fa2 (.a(a[2]), .b(b[2]), .cin(c2),  .sum(sum[2]), .cout(sum[3]));

endmodule