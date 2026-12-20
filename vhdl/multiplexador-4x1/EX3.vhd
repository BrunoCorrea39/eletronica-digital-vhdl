library ieee;
use ieee.std_logic_1164.all;

entity EX3 is
	port(
		A, B, C, D: in std_logic_vector (3 downto 0);
		sel: in integer range 0 to 3;
		y: out std_logic_vector (3 downto 0)
	);
end entity;

architecture basica of EX3 is
	begin
		y <= A when sel = 0 else
			  B when sel = 1 else
			  c when sel = 2 else
			  D;
end architecture;