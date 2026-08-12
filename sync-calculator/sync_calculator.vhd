library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity alu16_reg is
    Port (
        CLK    : in  STD_LOGIC;
        RESET  : in  STD_LOGIC;
        A      : in  STD_LOGIC_VECTOR(15 downto 0);
        B      : in  STD_LOGIC_VECTOR(15 downto 0);
        SEL    : in  STD_LOGIC_VECTOR(2 downto 0);
        RESULT : out STD_LOGIC_VECTOR(31 downto 0);
        ZERO   : out STD_LOGIC
    );
end alu16_reg;

architecture Behavioral of alu16_reg is

    signal Au      : unsigned(15 downto 0);
    signal Bu      : unsigned(15 downto 0);

    signal ALU_OUT : unsigned(31 downto 0);
    signal REG_OUT : unsigned(31 downto 0);

begin

    Au <= unsigned(A);
    Bu <= unsigned(B);

    -- Combinational ALU
    process(Au, Bu, SEL)
    begin

        ALU_OUT <= (others => '0');

        case SEL is

            -- Addition
            when "000" =>
                ALU_OUT <= resize(Au, 32) + resize(Bu, 32);

            -- Subtraction
            when "001" =>
                ALU_OUT <= resize(Au, 32) - resize(Bu, 32);

            -- Multiplication
            when "010" =>
                ALU_OUT <= Au * Bu;

            -- AND
            when "011" =>
                ALU_OUT(15 downto 0) <= Au and Bu;
                ALU_OUT(31 downto 16) <= (others => '0');

            -- OR
            when "100" =>
                ALU_OUT(15 downto 0) <= Au or Bu;
                ALU_OUT(31 downto 16) <= (others => '0');

            -- XOR
            when "101" =>
                ALU_OUT(15 downto 0) <= Au xor Bu;
                ALU_OUT(31 downto 16) <= (others => '0');

            -- Shift Left
            when "110" =>
                ALU_OUT <= shift_left(resize(Au, 32), 1);

            -- Shift Right
            when "111" =>
                ALU_OUT <= shift_right(resize(Au, 32), 1);

            when others =>
                ALU_OUT <= (others => '0');

        end case;

    end process;

    -- Output register with asynchronous reset
    process(CLK, RESET)
    begin

        if RESET = '1' then

            REG_OUT <= (others => '0');

        elsif rising_edge(CLK) then

            REG_OUT <= ALU_OUT;

        end if;

    end process;

    RESULT <= std_logic_vector(REG_OUT);

    ZERO <= '1' when REG_OUT = 0 else '0';

end Behavioral;
