library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity EX4 is
	generic (N: integer := 4);
	port(
		A, B: in std_logic_vector (N-1 downto 0);
		sel: in integer range 0 to 4;
		y: out std_logic_vector (N-1 downto 0)
	);
end entity;

architecture basica of EX4 is
	signal ua, ub, uy: unsigned (N-1 downto 0);
	begin
		ua <= unsigned(A);
		ub <= unsigned(B);
		y <= std_logic_vector(uy);
		
		uy <= ua+ub when sel=0 else
				ua-ub when sel=1 else
				ua and ub when sel=2 else
				ua or ub when sel=3 else
				ua xor ub;
end architecture;