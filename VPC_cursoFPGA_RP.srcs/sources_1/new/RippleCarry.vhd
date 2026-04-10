----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 13.02.2026 09:30:39
-- Design Name: 
-- Module Name: RippleCarry - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity RippleCarry is
    Generic (
        N : integer := 16
    );
    Port (
        A  : IN std_logic_vector(N-1 downto 0);
        B  : IN std_logic_vector(N-1 downto 0);
        Ci : IN std_logic;
        S  : OUT std_logic_vector(N-1 downto 0);
        Co : OUT std_logic
    );
end RippleCarry;

architecture Behavioral of RippleCarry is

    component FullAdder
        Port (  a, b, Ci    : IN std_logic;
                S, Co       : OUT std_logic);
    end component;

    signal carrys : std_logic_vector(N downto 0) := (others => '0');

begin

    n_bits: for i in 0 to N-1 generate
    begin
        FA: FullAdder
            port map (
                a   => A(i),
                b   => B(i),
                s   => S(i),
                Ci  => carrys(i),
                Co  => carrys(i+1)
            );
        
    end generate;

    carrys(0) <= Ci;
    Co <= carrys(N);

end Behavioral;
