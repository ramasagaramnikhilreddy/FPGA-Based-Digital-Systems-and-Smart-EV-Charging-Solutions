library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity elevator_controller is
    Port (
        clk         : in  STD_LOGIC;
        reset       : in  STD_LOGIC;

        request0    : in  STD_LOGIC;
        request1    : in  STD_LOGIC;
        request2    : in  STD_LOGIC;
        request3    : in  STD_LOGIC;

        currentFloor : out STD_LOGIC_VECTOR(1 downto 0);

        motorUp     : out STD_LOGIC;
        motorDown   : out STD_LOGIC;
        doorOpen    : out STD_LOGIC;
        busy        : out STD_LOGIC
    );
end elevator_controller;

architecture Behavioral of elevator_controller is

    type state_type is (
        IDLE,
        MOVE_UP,
        MOVE_DOWN,
        OPEN_DOOR,
        CLOSE_DOOR
    );

    signal present_state : state_type := IDLE;
    signal next_state    : state_type := IDLE;

    signal floor_reg : integer range 0 to 3 := 0;
    signal target    : integer range 0 to 3 := 0;

    signal doorCounter : integer range 0 to 5 := 0;

begin

--------------------------------------------------------------------
-- Register Process
--------------------------------------------------------------------

process(clk,reset)

begin

    if reset='1' then

        present_state <= IDLE;
        floor_reg <= 0;
        doorCounter <= 0;

    elsif rising_edge(clk) then

        present_state <= next_state;

        case present_state is

            when MOVE_UP =>

                if floor_reg < target then
                    floor_reg <= floor_reg + 1;
                end if;

            when MOVE_DOWN =>

                if floor_reg > target then
                    floor_reg <= floor_reg - 1;
                end if;

            when OPEN_DOOR =>

                if doorCounter < 5 then
                    doorCounter <= doorCounter + 1;
                end if;

            when CLOSE_DOOR =>

                doorCounter <= 0;

            when others =>

                null;

        end case;

    end if;

end process;

--------------------------------------------------------------------
-- Target Floor Selection
--------------------------------------------------------------------

process(request0,request1,request2,request3)

begin

    target <= floor_reg;

    if request0='1' then

        target <= 0;

    elsif request1='1' then

        target <= 1;

    elsif request2='1' then

        target <= 2;

    elsif request3='1' then

        target <= 3;

    end if;

end process;

--------------------------------------------------------------------
-- FSM Logic
--------------------------------------------------------------------

process(present_state,floor_reg,target,doorCounter)

begin

    next_state <= present_state;

    case present_state is

        when IDLE =>

            if target > floor_reg then

                next_state <= MOVE_UP;

            elsif target < floor_reg then

                next_state <= MOVE_DOWN;

            elsif target = floor_reg then

                next_state <= OPEN_DOOR;

            end if;

        when MOVE_UP =>

            if floor_reg = target then

                next_state <= OPEN_DOOR;

            end if;

        when MOVE_DOWN =>

            if floor_reg = target then

                next_state <= OPEN_DOOR;

            end if;

        when OPEN_DOOR =>

            if doorCounter = 5 then

                next_state <= CLOSE_DOOR;

            end if;

        when CLOSE_DOOR =>

            next_state <= IDLE;

    end case;

end process;

--------------------------------------------------------------------
-- Outputs
--------------------------------------------------------------------

motorUp <= '1'
    when present_state = MOVE_UP
    else '0';

motorDown <= '1'
    when present_state = MOVE_DOWN
    else '0';

doorOpen <= '1'
    when present_state = OPEN_DOOR
    else '0';

busy <= '0'
    when present_state = IDLE
    else '1';

currentFloor <= std_logic_vector(
                    to_unsigned(
                        floor_reg,
                        2));

end Behavioral;