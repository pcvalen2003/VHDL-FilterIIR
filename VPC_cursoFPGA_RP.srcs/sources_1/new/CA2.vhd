----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 02.03.2026 08:51:54
-- Design Name: 
-- Module Name: CA2 - Behavioral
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

entity CA2 is
    generic(
        N_bits : integer := 16
    );
    port(
        A : IN std_logic_vector(N_bits-1 downto 0);
        b : IN std_logic;
        O : OUT std_logic_vector(N_bits-1 downto 0)
    );
end CA2;

architecture Behavioral of CA2 is

begin


end Behavioral;
