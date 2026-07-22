library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity seven_segment_display is
    Port (
        binary_in  : in  STD_LOGIC_VECTOR(3 downto 0);
        enable     : in  STD_LOGIC;
        segment    : out STD_LOGIC_VECTOR(6 downto 0)
    );
end seven_segment_display;

architecture Behavioral of seven_segment_display is

begin

------------------------------------------------------------
-- Seven Segment Decoder
-- Segment Order : a b c d e f g
-- Common Cathode
------------------------------------------------------------

process(binary_in, enable)

begin

    if enable = '0' then

        segment <= "0000000";

    else

        case binary_in is

------------------------------------------------------------
-- Decimal Numbers
------------------------------------------------------------

            when "0000" =>

                segment <= "1111110";   -- 0

            when "0001" =>

                segment <= "0110000";   -- 1

            when "0010" =>

                segment <= "1101101";   -- 2

            when "0011" =>

                segment <= "1111001";   -- 3

            when "0100" =>

                segment <= "0110011";   -- 4

            when "0101" =>

                segment <= "1011011";   -- 5

            when "0110" =>

                segment <= "1011111";   -- 6

            when "0111" =>

                segment <= "1110000";   -- 7

            when "1000" =>

                segment <= "1111111";   -- 8

            when "1001" =>

                segment <= "1111011";   -- 9

------------------------------------------------------------
-- Hexadecimal Characters
------------------------------------------------------------

            when "1010" =>

                segment <= "1110111";   -- A

            when "1011" =>

                segment <= "0011111";   -- b

            when "1100" =>

                segment <= "1001110";   -- C

            when "1101" =>

                segment <= "0111101";   -- d

            when "1110" =>

                segment <= "1001111";   -- E

            when "1111" =>

                segment <= "1000111";   -- F

------------------------------------------------------------
-- Default
------------------------------------------------------------

            when others =>

                segment <= "0000001";

        end case;

    end if;

end process;

end Behavioral;