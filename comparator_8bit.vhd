library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity comparator_8bit is
    Port (
        A               : in  STD_LOGIC_VECTOR(7 downto 0);
        B               : in  STD_LOGIC_VECTOR(7 downto 0);
        signed_mode     : in  STD_LOGIC;

        equal           : out STD_LOGIC;
        greater_than    : out STD_LOGIC;
        less_than       : out STD_LOGIC;

        greater_equal   : out STD_LOGIC;
        less_equal      : out STD_LOGIC;
        not_equal       : out STD_LOGIC
    );
end comparator_8bit;

architecture Behavioral of comparator_8bit is

signal eq_reg  : STD_LOGIC := '0';
signal gt_reg  : STD_LOGIC := '0';
signal lt_reg  : STD_LOGIC := '0';

begin

----------------------------------------------------------
-- Comparator Logic
----------------------------------------------------------

process(A, B, signed_mode)

begin

    eq_reg <= '0';
    gt_reg <= '0';
    lt_reg <= '0';

    ------------------------------------------------------
    -- Unsigned Comparison
    ------------------------------------------------------

    if signed_mode = '0' then

        if unsigned(A) = unsigned(B) then

            eq_reg <= '1';

        elsif unsigned(A) > unsigned(B) then

            gt_reg <= '1';

        else

            lt_reg <= '1';

        end if;

    ------------------------------------------------------
    -- Signed Comparison
    ------------------------------------------------------

    else

        if signed(A) = signed(B) then

            eq_reg <= '1';

        elsif signed(A) > signed(B) then

            gt_reg <= '1';

        else

            lt_reg <= '1';

        end if;

    end if;

end process;

----------------------------------------------------------
-- Primary Outputs
----------------------------------------------------------

equal <= eq_reg;

greater_than <= gt_reg;

less_than <= lt_reg;

----------------------------------------------------------
-- Derived Outputs
----------------------------------------------------------

greater_equal <= eq_reg or gt_reg;

less_equal <= eq_reg or lt_reg;

not_equal <= not eq_reg;

----------------------------------------------------------
-- Optional Status Report (Simulation Only)
----------------------------------------------------------
-- synthesis translate_off

process(A, B)

begin

    report "Comparator Evaluation";

    report "Input A = "
        & integer'image(to_integer(unsigned(A)));

    report "Input B = "
        & integer'image(to_integer(unsigned(B)));

end process;

-- synthesis translate_on

end Behavioral;