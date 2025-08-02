module ALU_tb();
    reg [3:0] A,B;
    reg [1:0] S;
    wire [2:0] X;
    wire [3:0] Y,Z;
    wire C;
    
    ALU my_alu(
      A[3],A[2],A[1],A[0], B[3],B[2],B[1],B[0],S[0],S[1],C,
      X[0],X[1],X[2],Y[3],Y[2],Y[1],Y[0],Z[3],Z[2],Z[1],Z[0]);
  
    reg clk = 0;
    always begin
        #20 clk = ~clk;
    end


    
    initial begin
        $dumpfile("ALU_tb.vcd");
        $dumpvars(0, ALU_tb);

        $display("TESTCASES:\n");
        
        $display("SET 1:\n");
        
        A = 4'b000;
        B = 4'b0001;
        S = 2'b00;
        #20
        $display("Adder: 0000+0001:: Output: Sum = %b, Carry = %b\n", Y, C);

        A = 4'b0111;
        B = 4'b0101;
        S = 2'b01;
        #20
        $display("Subtractor: 0111-0101:: Output: Diff = %b, Carry = %b\n", Y, C);

        A = 4'b1000;
        B = 4'b1000;
        S = 2'b10;
        #20
        $display("Comparator: 1000==1000: Output = %b (Equal)\n", X);

        A = 4'b1000;
        B = 4'b1101;
        S = 2'b11;
        #20
        $display("ANDing: 1000 & 1101: Output = %b\n", Z);


        $display("SET-2\n");

        A = 4'b0110;
        B = 4'b0011;
        S = 2'b00;
        #20
        $display("Adder: 0110+0011:: Output: Sum = %b, Carry = %b\n", Y, C);

        A = 4'b0001;
        B = 4'b0011;
        S = 2'b01;
        #20
        $display("Subtractor: 0001-0011:: Output: Diff = %b, Carry = %b\n", Y, C);
       
        A = 4'b1111;
        B = 4'b1001;
        S = 2'b10;
        #20
        $display("Comparator: 1111</>1001: Output = %b (Greater)\n", X);

        A = 4'b0110;
        B = 4'b1001;
        S = 2'b11;
        #20
        $display("ANDing: 0110 & 1001: Output = %b\n", Z);

        $display("SET-3\n");

        A = 4'b1011;
        B = 4'b1101;
        S = 2'b00;
        #20
        $display("Adder: 1011+1101:: Output: Sum = %b, Carry = %b\n", Y, C);

        A = 4'b0101;
        B = 4'b0110;
        S = 2'b01;
        #20
        $display("Subtractor: 0101-0110:: Output: Diff = %b, Carry = %b\n", Y, C);

        A = 4'b0001;
        B = 4'b0101;
        S = 2'b10;
        #20
        $display("Comparator: 0000==0100: Output = %b (Lesser)\n", X);

        A = 4'b1111;
        B = 4'b1111;
        S = 2'b11;
        #20
        $display("ANDing: 1111 & 1111: Output = %b\n", Z);

        $display("SET-4\n");

        A = 4'b0101;
        B = 4'b0011;
        S = 2'b00;
        #20
        $display("Adder: 0101+0011:: Output: Sum = %b, Carry = %b\n", Y, C);

        A = 4'b1001;
        B = 4'b0111;
        S = 2'b01;
        #20
        $display("Subtractor: 1001-0111:: Output: Diff = %b, Carry = %b\n", Y, C);
       
        A= 4'b1000;
        B = 4'b0111;
        S = 2'b10;
        #20
        $display("Comparator: 1111</>1110: Output = %b \n", X);

        A = 4'b0010;
        B = 4'b1101;
        S = 2'b11;
        #20
        $display("ANDing: 0010 & 1101: Output = %b\n", Z);

        $display("SET-5\n");

        A = 4'b0111;
        B = 4'b1110;
        S = 2'b00;
        #20
        $display("Adder: 0011+1101:: Output: Sum = %b, Carry = %b\n", Y, C);

        A = 4'b1111;
        B = 4'b0101;
        S = 2'b01;
        #20
        $display("Subtractor: 1101-1110:: Output: Diff = %b, Carry = %b\n", Y, C);

        A = 4'b0111;
        B = 4'b1110;
        S = 2'b10;
        #20
        $display("Comparator: 0010==0100: Output = %b\n",X);

        A = 4'b0111;
        B = 4'b1110;
        S = 2'b11;
        #20
        $display("ANDing: 1100 & 1001: Output = %b\n", Z);


        $finish;

    end

endmodule