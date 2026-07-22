library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity testbench is
end testbench;

architecture Behavioral of testbench is

------------------------------------------------------------------
-- Clock Period
------------------------------------------------------------------

constant CLK_PERIOD : time := 20 ns;

------------------------------------------------------------------
-- Signals
------------------------------------------------------------------

signal clk                 : STD_LOGIC := '0';
signal reset               : STD_LOGIC := '1';

signal vehicle_detect      : STD_LOGIC := '0';
signal authentication_ok   : STD_LOGIC := '0';
signal battery_full        : STD_LOGIC := '0';
signal emergency_stop      : STD_LOGIC := '0';
signal solar_available     : STD_LOGIC := '0';
signal grid_available      : STD_LOGIC := '0';

signal charger_enable      : STD_LOGIC;
signal solar_enable        : STD_LOGIC;
signal grid_enable         : STD_LOGIC;
signal charging_complete   : STD_LOGIC;
signal fault               : STD_LOGIC;

signal state_out           : STD_LOGIC_VECTOR(2 downto 0);

------------------------------------------------------------------
-- DUT
------------------------------------------------------------------

begin

DUT : entity work.smart_ev_charging_controller

port map(

    clk                 => clk,
    reset               => reset,

    vehicle_detect      => vehicle_detect,
    authentication_ok   => authentication_ok,
    battery_full        => battery_full,
    emergency_stop      => emergency_stop,

    solar_available     => solar_available,
    grid_available      => grid_available,

    charger_enable      => charger_enable,
    solar_enable        => solar_enable,
    grid_enable         => grid_enable,

    charging_complete   => charging_complete,
    fault               => fault,

    state_out           => state_out

);

------------------------------------------------------------------
-- Clock Generator
------------------------------------------------------------------

Clock_Process : process

begin

    while true loop

        clk <= '0';
        wait for CLK_PERIOD/2;

        clk <= '1';
        wait for CLK_PERIOD/2;

    end loop;

end process;

------------------------------------------------------------------
-- Test Cases
------------------------------------------------------------------

Stimulus : process

begin

-------------------------------------------------------------
-- Reset
-------------------------------------------------------------

    reset <= '1';

    wait for 100 ns;

    reset <= '0';

-------------------------------------------------------------
-- Vehicle Detection
-------------------------------------------------------------

    vehicle_detect <= '1';

    wait for 80 ns;

-------------------------------------------------------------
-- Authentication Success
-------------------------------------------------------------

    authentication_ok <= '1';

    wait for 80 ns;

-------------------------------------------------------------
-- Solar Power Available
-------------------------------------------------------------

    solar_available <= '1';

    wait for 150 ns;

-------------------------------------------------------------
-- Battery Fully Charged
-------------------------------------------------------------

    battery_full <= '1';

    wait for 100 ns;

-------------------------------------------------------------
-- Remove Vehicle
-------------------------------------------------------------

    vehicle_detect <= '0';

    authentication_ok <= '0';

    battery_full <= '0';

    solar_available <= '0';

    wait for 150 ns;

-------------------------------------------------------------
-- Grid Charging Scenario
-------------------------------------------------------------

    vehicle_detect <= '1';

    authentication_ok <= '1';

    grid_available <= '1';

    wait for 200 ns;

-------------------------------------------------------------
-- Charging Complete
-------------------------------------------------------------

    battery_full <= '1';

    wait for 150 ns;

-------------------------------------------------------------
-- Emergency Stop Test
-------------------------------------------------------------

    battery_full <= '0';

    vehicle_detect <= '1';

    authentication_ok <= '1';

    emergency_stop <= '1';

    wait for 150 ns;

-------------------------------------------------------------
-- Clear Fault
-------------------------------------------------------------

    emergency_stop <= '0';

    reset <= '1';

    wait for 60 ns;

    reset <= '0';

-------------------------------------------------------------
-- Mixed Simulation
-------------------------------------------------------------

    vehicle_detect <= '1';

    authentication_ok <= '1';

    solar_available <= '1';

    wait for 120 ns;

    solar_available <= '0';

    grid_available <= '1';

    wait for 120 ns;

    battery_full <= '1';

    wait for 100 ns;

-------------------------------------------------------------
-- End Simulation
-------------------------------------------------------------

    wait;

end process;

end Behavioral;