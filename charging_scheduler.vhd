library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity charging_scheduler is
    Port (
        clk                 : in  STD_LOGIC;
        reset               : in  STD_LOGIC;

        request1            : in  STD_LOGIC;
        request2            : in  STD_LOGIC;
        request3            : in  STD_LOGIC;
        request4            : in  STD_LOGIC;

        priority1           : in  STD_LOGIC_VECTOR(1 downto 0);
        priority2           : in  STD_LOGIC_VECTOR(1 downto 0);
        priority3           : in  STD_LOGIC_VECTOR(1 downto 0);
        priority4           : in  STD_LOGIC_VECTOR(1 downto 0);

        charger_available   : in  STD_LOGIC;

        active_station      : out STD_LOGIC_VECTOR(1 downto 0);
        charging_enable     : out STD_LOGIC;
        queue_empty         : out STD_LOGIC;
        scheduler_busy      : out STD_LOGIC
    );
end charging_scheduler;

architecture Behavioral of charging_scheduler is

    signal selected_station : STD_LOGIC_VECTOR(1 downto 0);

begin

----------------------------------------------------------
-- Charging Scheduler
----------------------------------------------------------

process(
    request1,
    request2,
    request3,
    request4,
    priority1,
    priority2,
    priority3,
    priority4,
    charger_available)

begin

    selected_station <= "00";

    charging_enable <= '0';
    queue_empty <= '0';
    scheduler_busy <= '0';

----------------------------------------------------------
-- Queue Empty
----------------------------------------------------------

    if request1='0' and
       request2='0' and
       request3='0' and
       request4='0' then

        queue_empty <= '1';

----------------------------------------------------------
-- Charger Busy
----------------------------------------------------------

    elsif charger_available='0' then

        scheduler_busy <= '1';

----------------------------------------------------------
-- Priority Scheduling
----------------------------------------------------------

    else

        scheduler_busy <= '1';

        if request1='1' and priority1="11" then

            selected_station <= "00";

        elsif request2='1' and priority2="11" then

            selected_station <= "01";

        elsif request3='1' and priority3="11" then

            selected_station <= "10";

        elsif request4='1' and priority4="11" then

            selected_station <= "11";

----------------------------------------------------------
-- Medium Priority
----------------------------------------------------------

        elsif request1='1' and priority1="10" then

            selected_station <= "00";

        elsif request2='1' and priority2="10" then

            selected_station <= "01";

        elsif request3='1' and priority3="10" then

            selected_station <= "10";

        elsif request4='1' and priority4="10" then

            selected_station <= "11";

----------------------------------------------------------
-- Normal Priority
----------------------------------------------------------

        elsif request1='1' then

            selected_station <= "00";

        elsif request2='1' then

            selected_station <= "01";

        elsif request3='1' then

            selected_station <= "10";

        elsif request4='1' then

            selected_station <= "11";

        end if;

        charging_enable <= '1';

    end if;

end process;

----------------------------------------------------------
-- Active Charging Station
----------------------------------------------------------

active_station <= selected_station;

end Behavioral;