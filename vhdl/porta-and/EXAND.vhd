library ieee;
use ieee.std_logic_1164.all;

entity EXAND is
	port(
		A, B : in std_logic;
		y : out std_logic 
	);
end entity;

architecture basica of EXAND is

begin 
	y <= A and B;
end architecture;
