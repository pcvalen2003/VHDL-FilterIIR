----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 13.02.2026 09:21:00
-- Design Name: 
-- Module Name: FullAdder - Behavioral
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

entity FullAdder is 
    Port ( 
        a   : IN std_logic;
        b   : IN std_logic;
        Ci  : IN std_logic;

        S   : OUT std_logic;
        Co  : OUT std_logic
    );
end FullAdder;

architecture Behavioral of FullAdder is

begin

    S   <= a xor b xor Ci;
    Co  <= (a and b) or (b and Ci) or (Ci and a);

end Behavioral;
