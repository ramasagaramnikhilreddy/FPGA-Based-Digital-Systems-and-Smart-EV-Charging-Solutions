library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity smart_ev_charging_controller is
    Port (
        clk                 : in  STD_LOGIC;
        reset               : in  STD_LOGIC;

        vehicle_detect      : in  STD_LOGIC;
        authentication_ok   : in  STD_LOGIC;
        battery_full        : in  STD_LOGIC;
        emergency_stop      : in  STD_LOGIC;
        solar_available     : in  STD_LOGIC;
        grid_available      : in  STD_LOGIC;

        charger_enable      : out STD_LOGIC;
        solar_enable        : out STD_LOGIC;
        grid_enable         : out STD_LOGIC;
        charging_complete   : out STD_LOGIC;
        fault               : out STD_LOGIC;

        state_out           : out STD_LOGIC_VECTOR(2 downto 0)
    );
end smart_ev_charging_controller;

architecture Behavioral of smart_ev_charging_controller is

    type state_type is (
        IDLE,
        VEHICLE_DETECTED,
        AUTHENTICATION,
        WAIT_POWER,
        CHARGING,
        CHARGE_COMPLETE,
        FAULT_STATE
    );

    signal current_state : state_type := IDLE;
    signal next_state    : state_type := IDLE;

begin

----------------------------------------------------------
-- State Register
----------------------------------------------------------

process(clk, reset)

begin

    if reset = '1' then

        current_state <= IDLE;

    elsif rising_edge(clk) then

        current_state <= next_state;

    end if;

end process;

----------------------------------------------------------
-- Next State Logic
----------------------------------------------------------

process(current_state,
        vehicle_detect,
        authentication_ok,
        battery_full,
        emergency_stop,
        solar_available,
        grid_available)

begin

    next_state <= current_state;

    case current_state is

----------------------------------------------------------
-- Idle
----------------------------------------------------------

        when IDLE =>

            if vehicle_detect = '1' then
                next_state <= VEHICLE_DETECTED;
            end if;

----------------------------------------------------------
-- Vehicle Detection
----------------------------------------------------------

        when VEHICLE_DETECTED =>

            if emergency_stop = '1' then

                next_state <= FAULT_STATE;

            else

                next_state <= AUTHENTICATION;

            end if;

----------------------------------------------------------
-- Authentication
----------------------------------------------------------

        when AUTHENTICATION =>

            if emergency_stop = '1' then

                next_state <= FAULT_STATE;

            elsif authentication_ok = '1' then

                next_state <= WAIT_POWER;

            end if;

----------------------------------------------------------
-- Wait for Available Power Source
----------------------------------------------------------

        when WAIT_POWER =>

            if emergency_stop = '1' then

                next_state <= FAULT_STATE;

            elsif solar_available = '1' then

                next_state <= CHARGING;

            elsif grid_available = '1' then

                next_state <= CHARGING;

            end if;

----------------------------------------------------------
-- Charging
----------------------------------------------------------

        when CHARGING =>

            if emergency_stop = '1' then

                next_state <= FAULT_STATE;

            elsif battery_full = '1' then

                next_state <= CHARGE_COMPLETE;

            end if;

----------------------------------------------------------
-- Charging Complete
----------------------------------------------------------

        when CHARGE_COMPLETE =>

            if vehicle_detect = '0' then

                next_state <= IDLE;

            end if;

----------------------------------------------------------
-- Fault
----------------------------------------------------------

        when FAULT_STATE =>

            if reset = '1' then

                next_state <= IDLE;

            end if;

    end case;

end process;

----------------------------------------------------------
-- Output Logic
----------------------------------------------------------

process(current_state,
        solar_available,
        grid_available)

begin

    charger_enable <= '0';
    solar_enable <= '0';
    grid_enable <= '0';
    charging_complete <= '0';
    fault <= '0';

    case current_state is

----------------------------------------------------------
-- Idle
----------------------------------------------------------

        when IDLE =>

            null;

----------------------------------------------------------
-- Vehicle Detection
----------------------------------------------------------

        when VEHICLE_DETECTED =>

            null;

----------------------------------------------------------
-- Authentication
----------------------------------------------------------

        when AUTHENTICATION =>

            null;

----------------------------------------------------------
-- Wait Power Source
----------------------------------------------------------

        when WAIT_POWER =>

            if solar_available = '1' then

                solar_enable <= '1';

            elsif grid_available = '1' then

                grid_enable <= '1';

            end if;

----------------------------------------------------------
-- Charging
----------------------------------------------------------

        when CHARGING =>

            charger_enable <= '1';

            if solar_available = '1' then

                solar_enable <= '1';

            else

                grid_enable <= '1';

            end if;

----------------------------------------------------------
-- Charging Complete
----------------------------------------------------------

        when CHARGE_COMPLETE =>

            charging_complete <= '1';

----------------------------------------------------------
-- Fault
----------------------------------------------------------

        when FAULT_STATE =>

            charger_enable <= '0';
            solar_enable <= '0';
            grid_enable <= '0';
            fault <= '1';

    end case;

end process;

----------------------------------------------------------
-- State Encoding
----------------------------------------------------------

with current_state select

state_out <=

"000" when IDLE,
"001" when VEHICLE_DETECTED,
"010" when AUTHENTICATION,
"011" when WAIT_POWER,
"100" when CHARGING,
"101" when CHARGE_COMPLETE,
"110" when FAULT_STATE,
"111" when others;

end Behavioral;