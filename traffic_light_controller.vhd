library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity traffic_light_controller is
    Port (
        clk           : in  STD_LOGIC;
        reset         : in  STD_LOGIC;

        highway_red    : out STD_LOGIC;
        highway_yellow : out STD_LOGIC;
        highway_green  : out STD_LOGIC;

        side_red       : out STD_LOGIC;
        side_yellow    : out STD_LOGIC;
        side_green     : out STD_LOGIC
    );
end traffic_light_controller;

architecture Behavioral of traffic_light_controller is

    type state_type is (
        HW_GREEN,
        HW_YELLOW,
        ALL_RED_1,
        SIDE_GREEN,
        SIDE_YELLOW,
        ALL_RED_2
    );

    signal current_state : state_type := HW_GREEN;
    signal next_state    : state_type := HW_GREEN;

    signal timer : integer range 0 to 20 := 0;

    constant GREEN_TIME  : integer := 10;
    constant YELLOW_TIME : integer := 3;
    constant RED_TIME    : integer := 2;

begin

----------------------------------------------------------
-- State Register
----------------------------------------------------------

process(clk, reset)

begin

    if reset = '1' then

        current_state <= HW_GREEN;
        timer <= 0;

    elsif rising_edge(clk) then

        current_state <= next_state;

        if current_state /= next_state then

            timer <= 0;

        else

            timer <= timer + 1;

        end if;

    end if;

end process;

----------------------------------------------------------
-- FSM Logic
----------------------------------------------------------

process(current_state, timer)

begin

    next_state <= current_state;

    case current_state is

        when HW_GREEN =>

            if timer >= GREEN_TIME then
                next_state <= HW_YELLOW;
            end if;

        when HW_YELLOW =>

            if timer >= YELLOW_TIME then
                next_state <= ALL_RED_1;
            end if;

        when ALL_RED_1 =>

            if timer >= RED_TIME then
                next_state <= SIDE_GREEN;
            end if;

        when SIDE_GREEN =>

            if timer >= GREEN_TIME then
                next_state <= SIDE_YELLOW;
            end if;

        when SIDE_YELLOW =>

            if timer >= YELLOW_TIME then
                next_state <= ALL_RED_2;
            end if;

        when ALL_RED_2 =>

            if timer >= RED_TIME then
                next_state <= HW_GREEN;
            end if;

    end case;

end process;

----------------------------------------------------------
-- Output Logic
----------------------------------------------------------

process(current_state)

begin

    highway_red <= '0';
    highway_yellow <= '0';
    highway_green <= '0';

    side_red <= '0';
    side_yellow <= '0';
    side_green <= '0';

    case current_state is

        when HW_GREEN =>

            highway_green <= '1';
            side_red <= '1';

        when HW_YELLOW =>

            highway_yellow <= '1';
            side_red <= '1';

        when ALL_RED_1 =>

            highway_red <= '1';
            side_red <= '1';

        when SIDE_GREEN =>

            highway_red <= '1';
            side_green <= '1';

        when SIDE_YELLOW =>

            highway_red <= '1';
            side_yellow <= '1';

        when ALL_RED_2 =>

            highway_red <= '1';
            side_red <= '1';

    end case;

end process;

end Behavioral;