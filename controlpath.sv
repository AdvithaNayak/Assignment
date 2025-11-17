// CONTROL PATH

module controlpath(
  input  logic clock,
  input  logic reset,
  input  logic start,
  output logic clrA, clrB, clrOut,
  output logic loadA, loadB, loadOut,
  output logic en_add,
  output logic done
);
  typedef enum logic [2:0] {
    S0, S1, S2, S3, S4
  } state_t;

  state_t state;

  always_ff @(posedge clock or posedge reset) begin
    if (reset) begin
      state <= S0;
    end
    else begin
      unique case(state)
        S0 : state <= (start) ? S1 : S0;
        S1 : state <= S2;
        S2 : state <= S3;
        S3 : state <= S4;
        S4 : state <= S0;
        default: state <= S0;
      endcase
    end
  end

  always_comb begin
    // Default values
    clrA=0; clrB=0; clrOut=0;
    loadA=0; loadB=0; loadOut=0;
    en_add=0; done=0;

    unique case(state)
      S0: begin
        clrA=1; clrB=1; clrOut=1;
        if (start) begin
          loadA = 1'b1; // Load A when start is seen in S0
          clrA  = 1'b0; // Don't clear if we're loading
        end
      end
      
      S1: begin
        loadB = 1'b1; // Load B in this state
      end
      
      S2: begin
        en_add = 1'b1;  // This is the dedicated "add" cycle
      end
      
      S3: begin
        loadOut = 1'b1; // Load the result
      end
      
      S4: begin
        done = 1'b1;    // Signal done
      end
      
      default: begin
        clrA=1; clrB=1; clrOut=1;
      end
    endcase
  end

endmodule

