

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Divider_Subtraction is
    Generic (
        WIDTH : integer := 8  -- ??? ??????? (??????)
    );
    Port (
        clk      : in  STD_LOGIC;                      -- ?????? ????
        reset    : in  STD_LOGIC;                      -- ?????? ????
        start    : in  STD_LOGIC;                      -- ???? ??????
        dividend : in  STD_LOGIC_VECTOR(WIDTH-1 downto 0);  -- ????? (??? ??????)
        divisor  : in  STD_LOGIC_VECTOR(WIDTH-1 downto 0);   -- ?????????? (??? ??????)
        quotient : out STD_LOGIC_VECTOR(WIDTH-1 downto 0);   -- ?????????
        remainder: out STD_LOGIC_VECTOR(WIDTH-1 downto 0);   -- ?????????
        done     : out STD_LOGIC;                      -- ?????? ????? ??????
        error    : out STD_LOGIC                       -- ??? (????? ?? ???)
    );
end Divider_Subtraction;

architecture Behavioral of Divider_Subtraction is
    -- ?????????? ?????
    signal reg_dividend  : unsigned(WIDTH-1 downto 0);
    signal reg_divisor   : unsigned(WIDTH-1 downto 0);
    signal reg_quotient  : unsigned(WIDTH-1 downto 0);
    signal reg_remainder : unsigned(WIDTH-1 downto 0);
    
    -- ????? ????
    type state_type is (IDLE, CHECK_ZERO, SUBTRACT, DONE_STATE);
    signal state : state_type;
    
    -- ??????? ???? ????? ?????
    signal count : integer range 0 to WIDTH;
    
begin
   
    process(clk, reset)
    begin
        if reset = '1' then
            -- ???? ???? ??? ?????????
            state <= IDLE;
            reg_dividend  <= (others => '0');
            reg_divisor   <= (others => '0');
            reg_quotient  <= (others => '0');
            reg_remainder <= (others => '0');
            count <= 0;
            done <= '0';
            error <= '0';
            
        elsif rising_edge(clk) then
            case state is
               
                when IDLE =>
                    done <= '0';
                    error <= '0';
                    
                    if start = '1' then
                        -- ???????? ????????
                        reg_dividend <= unsigned(dividend);
                        reg_divisor  <= unsigned(divisor);
                        reg_quotient <= (others => '0');
                        reg_remainder <= (others => '0');
                        count <= 0;
                        
                        -- ????? ????? ?? ???
                        if divisor = (divisor'range => '0') then
                            state <= DONE_STATE;
                            error <= '1';
                        else
                            state <= CHECK_ZERO;
                        end if;
                    end if;
                
                
                when CHECK_ZERO =>
                    if reg_dividend = 0 then
                        -- ??? ????? ??? ????? ????????? ??? ???
                        reg_quotient <= (others => '0');
                        reg_remainder <= (others => '0');
                        state <= DONE_STATE;
                    else
                        -- ???? ?????? ?????
                        state <= SUBTRACT;
                    end if;
                
               
                when SUBTRACT =>
                    -- ??? ????? ?????? ?? ????? ?????????? ????
                    if reg_dividend >= reg_divisor then
                        -- ?????: Dividend = Dividend - Divisor
                        reg_dividend <= reg_dividend - reg_divisor;
                        -- ?????? ?????????
                        reg_quotient <= reg_quotient + 1;
                    else
                        -- ?? ??? ??? ???? ????? ???
                        state <= DONE_STATE;
                    end if;
                
             
                when DONE_STATE =>
                    -- ????????? ????? ?? ????? ???? ????? ???
                    reg_remainder <= reg_dividend;
                    -- ????????
                    quotient <= std_logic_vector(reg_quotient);
                    remainder <= std_logic_vector(reg_remainder);
                    done <= '1';
                    
                    -- ????? ???? ?????? ????
                    if start = '0' then
                        state <= IDLE;
                    end if;
                    
            end case;
        end if;
    end process;

end Behavioral;