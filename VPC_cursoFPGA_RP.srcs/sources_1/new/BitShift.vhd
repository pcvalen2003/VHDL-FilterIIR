----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 18.02.2026 09:04:12
-- Design Name: 
-- Module Name: BitShift - Behavioral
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

entity BitShift is
    Generic (
        N_signal : integer := 16;
        N_coefficient : integer := 16
    );
    Port (
        S : IN std_logic_vector(N_signal-1 downto 0);               -- señal
        C : IN std_logic_vector(N_coefficient-1 downto 0);          -- coeficiente
        O : OUT std_logic_vector(N_signal+N_coefficient-1 downto 0) -- salida
    );
end BitShift;



architecture Behavioral of BitShift is

    component RippleCarry
        Generic (   N   : integer);
        Port (  A, B    : IN std_logic_vector(N-1 downto 0);
                S       : OUT std_logic_vector(N-1 downto 0);
                Co      : OUT std_logic);
    end component;

    constant N_bits : integer := N_signal+N_coefficient;

    type sum_t is array (0 to N_coefficient-1) of std_logic_vector(N_bits-1 downto 0);
    signal partial_sum  : sum_t := (others => (others => '0'));
    signal bitshifted   : sum_t := (others => (others => '0')); 

begin

    partial_sum(0)(N_signal-1 downto 0) <=        S(N_signal-1 downto 0) when C(0) = '1'                         else (others => '0');
    partial_sum(0)(N_bits-1 downto N_signal) <= (others => '1')        when C(0) = '1' and S(N_signal-1) = '1' else (others => '0');

    bits: for i in 1 to N_coefficient-1 generate 
    begin
        
        -- conformación de cada bit-shifted en función de coeficiente (bit) y completando según signo de S
        bitshifted(i)(N_signal-1+i downto i)        <= S(N_signal-1 downto 0) when C(i) = '1'                         else (others => '0');
        bitshifted(i)(N_bits-1 downto N_signal+i) <= (others => '1')        when C(i) = '1' and S(N_signal-1) = '1' else (others => '0');

        sum: RippleCarry 
            generic map (N_bits)
            port map (
                A => partial_sum(i-1),
                B => bitshifted(i),
                S => partial_sum(i),
                Co => open
            );

    end generate;

    O <= partial_sum(N_coefficient-1);

end Behavioral;
