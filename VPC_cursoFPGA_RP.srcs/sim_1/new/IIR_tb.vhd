----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 24.02.2026 12:20:59
-- Design Name: 
-- Module Name: IIR_tb - Behavioral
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
use IEEE.numeric_std.all;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity IIR_tb is
end IIR_tb;

architecture tb of IIR_tb is
    component FilterFIR
    Generic(    N_signal   : integer := 12;
                N_out      : integer := 32);
    Port (      S          : in std_logic_vector(N_signal-1 downto 0);
                CLK        : in std_logic;
                data_valid : in std_logic;
                O          : out std_logic_vector(N_out-1 downto 0));
    end component;

    constant N_signal : integer := 12;
    constant N_out : integer := 32;

    signal S          : std_logic_vector (N_signal-1 downto 0);
    signal CLK        : std_logic;
    signal data_valid : std_logic;
    signal O          : std_logic_vector (N_out-1 downto 0);

    constant TbPeriod : time := 1000 ns; -- Período del CLK
    signal TbClock : std_logic := '0';
    signal TbSimEnded : std_logic := '0';



    -- Estímulos
    type stim_array is array (natural range <>) of std_logic_vector(11 downto 0);

    constant stim_4 : stim_array := (
        std_logic_vector(to_signed(    0, 12)),
        std_logic_vector(to_signed( 2047, 12)),
        std_logic_vector(to_signed(    0, 12)),
        std_logic_vector(to_signed(-2048, 12))
    );

    constant stim_10 : stim_array := (
        std_logic_vector(to_signed(    0, 12)),
        std_logic_vector(to_signed( 1203, 12)),
        std_logic_vector(to_signed( 1947, 12)),
        std_logic_vector(to_signed( 1947, 12)),
        std_logic_vector(to_signed( 1203, 12)),
        std_logic_vector(to_signed(    0, 12)),
        std_logic_vector(to_signed(-1203, 12)),
        std_logic_vector(to_signed(-1947, 12)),
        std_logic_vector(to_signed(-1947, 12)),
        std_logic_vector(to_signed(-1203, 12))
    );

    constant stim_20 : stim_array := (
        std_logic_vector(to_signed(    0, 12)),
        std_logic_vector(to_signed(  633, 12)),
        std_logic_vector(to_signed( 1203, 12)),
        std_logic_vector(to_signed( 1656, 12)),
        std_logic_vector(to_signed( 1947, 12)),
        std_logic_vector(to_signed( 2047, 12)),
        std_logic_vector(to_signed( 1947, 12)),
        std_logic_vector(to_signed( 1656, 12)),
        std_logic_vector(to_signed( 1203, 12)),
        std_logic_vector(to_signed(  633, 12)),
        std_logic_vector(to_signed(    0, 12)),
        std_logic_vector(to_signed( -633, 12)),
        std_logic_vector(to_signed(-1203, 12)),
        std_logic_vector(to_signed(-1656, 12)),
        std_logic_vector(to_signed(-1947, 12)),
        std_logic_vector(to_signed(-2047, 12)),
        std_logic_vector(to_signed(-1947, 12)),
        std_logic_vector(to_signed(-1656, 12)),
        std_logic_vector(to_signed(-1203, 12)),
        std_logic_vector(to_signed( -633, 12))
    );




begin

    dut : FilterFIR
    port map (S          => S,
              CLK        => CLK,
              data_valid => data_valid,
              O          => O);

    -- Generción del Clock del Testbench
    TbClock <= not TbClock after TbPeriod/2 when TbSimEnded /= '1' else '0';

    CLK <= TbClock; -- conecto clock a CLK

    stimuli : process
    begin
        S <= (others => '0');

        data_valid <= '0';
        wait for 10 * TbPeriod;

        data_valid <= '1';
        for i in 0 to 3 loop
            for j in 0 to 3 loop
                S <= stim_4(j);
                wait for TbPeriod;
            end loop;
        end loop;
        S <= (others => '0');
        wait for TbPeriod*2;

        data_valid <= '0';
        wait for 10 * TbPeriod;

        data_valid <= '1';
        for i in 0 to 3 loop
            for j in 0 to 9 loop
                S <= stim_10(j);
                wait for TbPeriod;
            end loop;
        end loop;
        S <= (others => '0');
        wait for TbPeriod*2;

        data_valid <= '0';
        wait for 10 * TbPeriod;

        data_valid <= '1';
        for i in 0 to 3 loop
            for j in 0 to 19 loop
                S <= stim_20(j);
                wait for TbPeriod;
            end loop;
        end loop;
        S <= (others => '0');
        wait for TbPeriod*2;
        data_valid <= '0';

        wait for 10 * TbPeriod;
        TbSimEnded <= '1';
        wait;
    end process;

end tb;
