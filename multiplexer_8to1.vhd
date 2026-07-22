library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity multiplexer_8to1 is
    Port (
        D0  : in  STD_LOGIC_VECTOR(7 downto 0);
        D1  : in  STD_LOGIC_VECTOR(7 downto 0);
        D2  : in  STD_LOGIC_VECTOR(7 downto 0);
        D3  : in  STD_LOGIC_VECTOR(7 downto 0);
        D4  : in  STD_LOGIC_VECTOR(7 downto 0);
        D5  : in  STD_LOGIC_VECTOR(7 downto 0);
        D6  : in  STD_LOGIC_VECTOR(7 downto 0);
        D7  : in  STD_LOGIC_VECTOR(7 downto 0);

        SEL : in  STD_LOGIC_VECTOR(2 downto 0);

        EN  : in  STD_LOGIC;

        Y   : out STD_LOGIC_VECTOR(7 downto 0)
    );
end multiplexer_8to1;

architecture Behavioral of multiplexer_8to1 is

begin

----------------------------------------------------------
-- 8:1 Multiplexer
----------------------------------------------------------

process(D0,D1,D2,D3,D4,D5,D6,D7,SEL,EN)

begin

    if EN = '0' then

        Y <= (others => '0');

    else

        case SEL is

            when "000" =>

                Y <= D0;

            when "001" =>

                Y <= D1;

            when "010" =>

                Y <= D2;

            when "011" =>

                Y <= D3;

            when "100" =>

                Y <= D4;

            when "101" =>

                Y <= D5;

            when "110" =>

                Y <= D6;

            when "111" =>

                Y <= D7;

            when others =>

                Y <= (others => '0');

        end case;

    end if;

end process;

end Behavioral;