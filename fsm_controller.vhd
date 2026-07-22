library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity fsm_controller is
    Port (
        clk         : in  STD_LOGIC;
        reset       : in  STD_LOGIC;

        start       : in  STD_LOGIC;
        sensor      : in  STD_LOGIC;
        stop        : in  STD_LOGIC;

        state_out   : out STD_LOGIC_VECTOR(2 downto 0);

        ready       : out STD_LOGIC;
        running     : out STD_LOGIC;
        finished    : out STD_LOGIC;
        error_flag  : out STD_LOGIC
    );
end fsm_controller;

architecture Behavioral of fsm_controller is

    type state_type is (
        IDLE,
        INITIALIZE,
        WAIT_SENSOR,
        PROCESS_DATA,
        VERIFY_RESULT,
        COMPLETE,
        ERROR_STATE
    );

    signal current_state : state_type := IDLE;
    signal next_state    : state_type := IDLE;

    signal timeout_counter : integer range 0 to 50 := 0;

begin

-------------------------------------------------------------
-- State Register
-------------------------------------------------------------

process(clk, reset)

begin

    if reset = '1' then

        current_state <= IDLE;
        timeout_counter <= 0;

    elsif rising_edge(clk) then

        current_state <= next_state;

        if current_state /= next_state then

            timeout_counter <= 0;

        else

            timeout_counter <= timeout_counter + 1;

        end if;

    end if;

end process;

-------------------------------------------------------------
-- Next State Logic
-------------------------------------------------------------

process(current_state,
        start,
        sensor,
        stop,
        timeout_counter)

begin

    next_state <= current_state;

    case current_state is

        when IDLE =>

            if start = '1' then
                next_state <= INITIALIZE;
            end if;

        when INITIALIZE =>

            next_state <= WAIT_SENSOR;

        when WAIT_SENSOR =>

            if sensor = '1' then

                next_state <= PROCESS_DATA;

            elsif timeout_counter > 20 then

                next_state <= ERROR_STATE;

            end if;

        when PROCESS_DATA =>

            next_state <= VERIFY_RESULT;

        when VERIFY_RESULT =>

            if stop = '1' then

                next_state <= COMPLETE;

            else

                next_state <= WAIT_SENSOR;

            end if;

        when COMPLETE =>

            next_state <= IDLE;

        when ERROR_STATE =>

            if reset = '1' then

                next_state <= IDLE;

            end if;

    end case;

end process;

-------------------------------------------------------------
-- Output Logic
-------------------------------------------------------------

ready <= '1'
when current_state = IDLE
else '0';

running <= '1'
when (current_state = INITIALIZE) or
     (current_state = WAIT_SENSOR) or
     (current_state = PROCESS_DATA) or
     (current_state = VERIFY_RESULT)
else '0';

finished <= '1'
when current_state = COMPLETE
else '0';

error_flag <= '1'
when current_state = ERROR_STATE
else '0';

-------------------------------------------------------------
-- State Encoding
-------------------------------------------------------------

process(current_state)

begin

    case current_state is

        when IDLE =>
            state_out <= "000";

        when INITIALIZE =>
            state_out <= "001";

        when WAIT_SENSOR =>
            state_out <= "010";

        when PROCESS_DATA =>
            state_out <= "011";

        when VERIFY_RESULT =>
            state_out <= "100";

        when COMPLETE =>
            state_out <= "101";

        when ERROR_STATE =>
            state_out <= "110";

    end case;

end process;

end Behavioral;