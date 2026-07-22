library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity alu_8bit is
    Port (
        A           : in  STD_LOGIC_VECTOR(7 downto 0);
        B           : in  STD_LOGIC_VECTOR(7 downto 0);
        ALU_Select  : in  STD_LOGIC_VECTOR(2 downto 0);

        Result      : out STD_LOGIC_VECTOR(7 downto 0);
        Carry       : out STD_LOGIC;
        Zero        : out STD_LOGIC;
        Overflow    : out STD_LOGIC
    );
end alu_8bit;

architecture Behavioral of alu_8bit is

    signal tempResult  : unsigned(8 downto 0);
    signal resultReg   : STD_LOGIC_VECTOR(7 downto 0);
    signal carryReg    : STD_LOGIC := '0';
    signal overflowReg : STD_LOGIC := '0';

begin

------------------------------------------------------------
-- ALU Operations
------------------------------------------------------------

process(A,B,ALU_Select)

variable tempAdd : unsigned(8 downto 0);
variable tempSub : unsigned(8 downto 0);

begin

    resultReg    <= (others => '0');
    carryReg     <= '0';
    overflowReg  <= '0';

    case ALU_Select is

------------------------------------------------------------
-- Addition
------------------------------------------------------------

        when "000" =>

            tempAdd := ('0' & unsigned(A)) +
                       ('0' & unsigned(B));

            resultReg   <= std_logic_vector(tempAdd(7 downto 0));
            carryReg    <= tempAdd(8);

            if (A(7)=B(7)) and
               (A(7)/=tempAdd(7)) then
                overflowReg <= '1';
            end if;

------------------------------------------------------------
-- Subtraction
------------------------------------------------------------

        when "001" =>

            tempSub := ('0' & unsigned(A)) -
                       ('0' & unsigned(B));

            resultReg  <= std_logic_vector(tempSub(7 downto 0));
            carryReg   <= tempSub(8);

            if (A(7)/=B(7)) and
               (A(7)/=tempSub(7)) then
                overflowReg <= '1';
            end if;

------------------------------------------------------------
-- AND
------------------------------------------------------------

        when "010" =>

            resultReg <= A and B;

------------------------------------------------------------
-- OR
------------------------------------------------------------

        when "011" =>

            resultReg <= A or B;

------------------------------------------------------------
-- XOR
------------------------------------------------------------

        when "100" =>

            resultReg <= A xor B;

------------------------------------------------------------
-- NOT A
------------------------------------------------------------

        when "101" =>

            resultReg <= not A;

------------------------------------------------------------
-- Increment
------------------------------------------------------------

        when "110" =>

            tempAdd := ('0' & unsigned(A)) + 1;

            resultReg <= std_logic_vector(tempAdd(7 downto 0));

            carryReg <= tempAdd(8);

------------------------------------------------------------
-- Decrement
------------------------------------------------------------

        when others =>

            tempSub := ('0' & unsigned(A)) - 1;

            resultReg <= std_logic_vector(tempSub(7 downto 0));

            carryReg <= tempSub(8);

    end case;

end process;

------------------------------------------------------------
-- Outputs
------------------------------------------------------------

Result <= resultReg;

Carry <= carryReg;

Overflow <= overflowReg;

------------------------------------------------------------
-- Zero Flag
------------------------------------------------------------

process(resultReg)

begin

    if resultReg = "00000000" then

        Zero <= '1';

    else

        Zero <= '0';

    end if;

end process;

end Behavioral;