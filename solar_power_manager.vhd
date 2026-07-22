library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity solar_power_manager is
    Port (
        clk                 : in  STD_LOGIC;
        reset               : in  STD_LOGIC;

        solar_voltage_ok    : in  STD_LOGIC;
        battery_available   : in  STD_LOGIC;
        grid_available      : in  STD_LOGIC;
        charging_request    : in  STD_LOGIC;
        overload_detected   : in  STD_LOGIC;

        solar_enable        : out STD_LOGIC;
        battery_enable      : out STD_LOGIC;
        grid_enable         : out STD_LOGIC;

        system_ready        : out STD_LOGIC;
        fault               : out STD_LOGIC;

        source_select       : out STD_LOGIC_VECTOR(1 downto 0)
    );
end solar_power_manager;

architecture Behavioral of solar_power_manager is

    type state_type is (
        IDLE,
        SOLAR_MODE,
        BATTERY_MODE,
        GRID_MODE,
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
        charging_request,
        solar_voltage_ok,
        battery_available,
        grid_available,
        overload_detected)

begin

    next_state <= current_state;

    case current_state is

----------------------------------------------------------
-- IDLE
----------------------------------------------------------

        when IDLE =>

            if overload_detected = '1' then

                next_state <= FAULT_STATE;

            elsif charging_request = '1' then

                if solar_voltage_ok = '1' then

                    next_state <= SOLAR_MODE;

                elsif battery_available = '1' then

                    next_state <= BATTERY_MODE;

                elsif grid_available = '1' then

                    next_state <= GRID_MODE;

                end if;

            end if;

----------------------------------------------------------
-- SOLAR MODE
----------------------------------------------------------

        when SOLAR_MODE =>

            if overload_detected = '1' then

                next_state <= FAULT_STATE;

            elsif solar_voltage_ok = '0' then

                if battery_available = '1' then

                    next_state <= BATTERY_MODE;

                elsif grid_available = '1' then

                    next_state <= GRID_MODE;

                else

                    next_state <= IDLE;

                end if;

            elsif charging_request = '0' then

                next_state <= IDLE;

            end if;

----------------------------------------------------------
-- BATTERY MODE
----------------------------------------------------------

        when BATTERY_MODE =>

            if overload_detected = '1' then

                next_state <= FAULT_STATE;

            elsif solar_voltage_ok = '1' then

                next_state <= SOLAR_MODE;

            elsif battery_available = '0' then

                if grid_available = '1' then

                    next_state <= GRID_MODE;

                else

                    next_state <= IDLE;

                end if;

            elsif charging_request = '0' then

                next_state <= IDLE;

            end if;

----------------------------------------------------------
-- GRID MODE
----------------------------------------------------------

        when GRID_MODE =>

            if overload_detected = '1' then

                next_state <= FAULT_STATE;

            elsif solar_voltage_ok = '1' then

                next_state <= SOLAR_MODE;

            elsif charging_request = '0' then

                next_state <= IDLE;

            end if;

----------------------------------------------------------
-- FAULT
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

process(current_state)

begin

    solar_enable   <= '0';
    battery_enable <= '0';
    grid_enable    <= '0';

    system_ready   <= '0';
    fault          <= '0';

    case current_state is

        when IDLE =>

            source_select <= "00";

        when SOLAR_MODE =>

            solar_enable <= '1';
            system_ready <= '1';
            source_select <= "01";

        when BATTERY_MODE =>

            battery_enable <= '1';
            system_ready <= '1';
            source_select <= "10";

        when GRID_MODE =>

            grid_enable <= '1';
            system_ready <= '1';
            source_select <= "11";

        when FAULT_STATE =>

            fault <= '1';
            source_select <= "00";

    end case;

end process;

end Behavioral;