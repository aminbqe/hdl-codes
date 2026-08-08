library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity calculator is
    Port (
        A      : in  STD_LOGIC_VECTOR(15 downto 0);
        B      : in  STD_LOGIC_VECTOR(15 downto 0);
        SEL    : in  STD_LOGIC_VECTOR(1 downto 0);
        RESULT : out STD_LOGIC_VECTOR(31 downto 0)
    );
end calculator;

architecture Behavioral of calculator is

    signal Au : unsigned(15 downto 0);
    signal Bu : unsigned(15 downto 0);
    signal R  : unsigned(31 downto 0);

begin

    Au <= unsigned(A);
    Bu <= unsigned(B);

    process(Au, Bu, SEL)
    begin

        case SEL is

            when "00" =>
                R <= resize(Au, 32) + resize(Bu, 32);

            when "01" =>
                R <= resize(Au, 32) - resize(Bu, 32);

            when "10" =>
                R <= Au * Bu;

            when "11" =>
                R(15 downto 0) <= Au and Bu;
                R(31 downto 16) <= (others => '0');

            when others =>
                R <= (others => '0');

        end case;

    end process;

    RESULT <= std_logic_vector(R);

end Behavioral;