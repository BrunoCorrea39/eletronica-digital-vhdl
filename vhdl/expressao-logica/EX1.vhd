library ieee;
use ieee.std_logic_1164.all;

entity EX1 is
	port(
		A, B, C : in std_logic;
		y: out std_logic
		);
end entity;

architecture basica of EX1 is
	begin
		y <= (A and B) or C;
end architecture;