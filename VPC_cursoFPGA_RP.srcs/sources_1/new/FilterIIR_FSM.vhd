----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 10.04.2026 08:19:35
-- Design Name: 
-- Module Name: FilterIIR_FSM - Behavioral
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


-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity FilterIIR_FSM is
    Generic(
        N_signal    : integer := 12;
        N_out       : integer := 32
    );
    Port (
        S : IN std_logic_vector(N_signal-1 downto 0);  -- entrada en CA12
        CLK : IN std_logic;
        data_valid : IN std_logic;
        O : OUT std_logic_vector(N_out-1 downto 0)  -- salida en CA32
    );
end FilterIIR_FSM;

architecture Behavioral of FilterIIR_FSM is

    signal signal_in : std_logic_vector(N_signal-1 downto 0) := (others => '0');

    -- Memoria
    constant N_taps : integer := 2;
    type mem_t is array (0 to N_taps-1) of std_logic_vector(N_signal-1 downto 0);
    signal mem_in : mem_t := (others => (others => '0'));
    signal mem_out : mem_t := (others => (others => '0')); 

    -- Coeficientes
    constant a0 : integer := 138;
    constant a1 : integer := 276;
    constant a2 : integer := 138;
    constant b1 : integer := 2341;
    constant b2 : integer := 845; -- esta resta!

    constant N_coef : integer := 20; -- cantidad de bits

    constant resta : std_logic_vector(4 downto 0) := "10000"; -- acá se indica qué índices restan!

    -- Señales auxiliares
    type sum_t is array (0 to 4) of std_logic_vector(N_out-1 downto 0);
    signal partial_sum : sum_t := (others => (others => '0'));
    signal multiplied  : sum_t := (others => (others => '0'));
    signal mult_latch  : sum_t := (others => (others => '0'));
    signal mult_signed : sum_t := (others => (others => '0'));

    -- Máquina de estados
    type state_t is (io_latch, internal0);
    signal state : state_t := io_latch;
    

    -- Componentes
    component BitShift
    Generic (   N_signal        : integer := 16;
                N_coefficient   : integer := 16);

    Port (      S               : IN std_logic_vector(N_signal-1 downto 0);               -- señal
                C               : IN std_logic_vector(N_coefficient-1 downto 0);          -- coeficiente
                O               : OUT std_logic_vector(N_signal+N_coefficient-1 downto 0));
    end component;

    component RippleCarry
        Generic (   N   : integer);
        Port (  A, B    : IN std_logic_vector(N-1 downto 0);
                Ci      : IN std_logic;
                S       : OUT std_logic_vector(N-1 downto 0);
                Co      : OUT std_logic);
    end component;


begin

    -- Productos con los coeficientes
    m0: BitShift
    generic map(N_signal, N_coef)
    port map (
        S => signal_in,
        C => std_logic_vector(to_unsigned(a0, N_coef)),
        O => multiplied(0));

    m1: BitShift
    generic map(N_signal, N_coef)
    port map (
        S => mem_in(0),
        C => std_logic_vector(to_unsigned(a1, N_coef)),
        O => multiplied(1));
        
    m2: BitShift
    generic map(N_signal, N_coef)
    port map (
        S => mem_in(1),
        C => std_logic_vector(to_unsigned(a2, N_coef)),
        O => multiplied(2));
        
    m3: BitShift
    generic map(N_signal, N_coef)
    port map (
        S => mem_out(0),
        C => std_logic_vector(to_unsigned(b1, N_coef)),
        O => multiplied(3));
        
    m4: BitShift
    generic map(N_signal, N_coef)
    port map (
        S => mem_out(1),
        C => std_logic_vector(to_unsigned(b2, N_coef)),
        O => multiplied(4));


    -- Ya teniendo todos los productos en 'multiplied' ahora solo tengo que hacer las sumas
    partial_sum(0) <= mult_latch(0);

    sumas: for i in 1 to 4 generate
        mult_signed(i) <= mult_latch(i) when resta(i) = '0' else not(mult_latch(i));
            -- si toca restar, invierto el resultado. Esto todavía no es CA2

        add: RippleCarry
        generic map(N_out)
        port map(
            A => partial_sum(i-1),
            B => mult_signed(i),
            Ci => resta(i),     -- para la resta aprovecho este bit para sumar 1 y formar el CA2
            S => partial_sum(i),
            Co => open);
    end generate;



    -- Guardado de memoria, latches in-out y FSM
    process(CLK) is
    begin
        if(rising_edge(CLK)) then
            case state is
                when io_latch =>    -- latch de entrada y salida
                    if(data_valid = '1') then -- solo si t_valid a la entrada
                        mem_out(1) <= mem_out(0);
                        mem_out(0) <= partial_sum(4)(N_out-1 downto N_out-N_signal);

                        mem_in(1) <= mem_in(0);
                        mem_in(0) <= signal_in;
                        signal_in <= S;

                        -- Resultado!!!
                        O <= partial_sum(4);

                        -- cambio de estado
                        state <= internal0;
                    end if;

                when internal0 =>   -- registro intermedio
                    mult_latch <= multiplied;

                    state <= io_latch;

            end case;
        end if;
    end process;

end Behavioral;
