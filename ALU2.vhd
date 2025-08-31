LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.STD_LOGIC_UNSIGNED.ALL;
USE IEEE.NUMERIC_STD.ALL;

ENTITY ALU2 IS
	PORT (
		A ,B : IN unsigned(7 DOWNTO 0);
		OP: IN unsigned(15 downto 0);
		neg: OUT STD_LOGIC;
		R1: OUT unsigned(3 DOWNTO 0);--lower 4bits of 8bits Result
		R2: OUT unsigned(3 DOWNTO 0));--higher 4bits of 8bits Result
END ALU2;

ARCHITECTURE Behavior OF ALU2 IS
SIGNAL Result: unsigned(7 DOWNTO 0);


BEGIN
PROCESS (OP,A,B)
BEGIN
CASE (OP) IS
	WHEN "0000000000000001" => --Function 1 - decrement by 9
		neg <= '0';
		Result <= B - "1001";

	WHEN "0000000000000010"  => --Function 2 - Swap The Lower 4 Bits with the Upper 4 bits of B
		neg <= '0';

		Result(0)<= B(4); 
		Result(1)<= B(5);
		Result(2)<= B(6);
		Result(3)<= B(7);
		Result(4)<= B(0);
		Result(5)<= B(1);
		Result(6)<= B(2);
		Result(7)<= B(3);

	WHEN "0000000000000100" =>--Function 3 - Shift A to left by 2 bits, input bit = 0 (SHL)
		neg <= '0';
		Result <= A sll 2;
		
	WHEN "0000000000001000" =>--Function 4 - Produce the result of NANDing A and B
		neg <= '0';
		Result <= NOT(A AND B);
		
	WHEN "0000000000010000" =>--Function 5 - Find the greater value of A and B and produce the results (Max(A,B))
		IF A > B THEN
        Result <= A; -- Assign A to Result if A is greater
		ELSE
        Result <= B; -- Assign B to Result otherwise
   END IF;
	 
	WHEN "0000000000100000" =>--Function 6 - Invert the even bits of B
	
		Result(0) <= NOT (B(0)); -- Invert bit 0 (even)
		Result(1) <= B(1);     -- Keep bit 1 (odd)
		Result(2) <= NOT (B(2)); -- Invert bit 2 (even)
		Result(3) <= B(3);     -- Keep bit 3 (odd)
		Result(4) <= NOT (B(4)); -- Invert bit 4 (even)
		Result(5) <= B(5);     -- Keep bit 5 (odd)
		Result(6) <= NOT (B(6)); -- Invert bit 6 (even)
		Result(7) <= B(7);     -- Keep bit 7 (odd);
	 
	WHEN "0000000001000000" =>--Function 7 - Produce null on the output
		neg <= '0';
		Result <= null;
	
	WHEN "0000000010000000" =>--Function 8 - Replace The Upper 4 bits of B with the Upper 4 bits of A
	
		Result(7 DOWNTO 4) <= A(7 DOWNTO 4); -- Copy upper 4 bits of A to Result
		Result(3 DOWNTO 0) <= B(3 DOWNTO 0); -- Keep lower 4 bits of B in Result

		WHEN OTHERS => -- don't care
		
END CASE;
END PROCESS;

		R1 <= Result(3 DOWNTO 0);
		R2 <= Result(7 DOWNTO 4);

END Behavior;
