library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity ALU is
    port (
        A      : in  std_logic_vector(7 downto 0);  -- Operandu A
        B      : in  std_logic_vector(7 downto 0);  -- Operandu B
        C      : out std_logic_vector(7 downto 0);  -- Rezultatul
        btnL   : in  std_logic;                      -- Buton Left (AND)
        btnU   : in  std_logic;                      -- Buton Up (OR)
        btnD   : in  std_logic;                      -- Buton Down (NAND)
        btnR   : in  std_logic                       -- Buton Right (NOR)
    );
end ALU;

architecture behavior of ALU is
begin
    process(A, B, btnL, btnU, btnD, btnR)
    begin
        -- Ini?ializare: nu face nimic dacã nu este apãsat niciun buton
        C <= (others => '0');

        -- Opera?ia OR (btnU = 1)
        if btnU = '1' then
            C <= A or B;
        -- Opera?ia AND (btnL = 1)
        elsif btnL = '1' then
            C <= A and B;
        -- Opera?ia NAND (btnD = 1)
        elsif btnD = '1' then
            C <= not (A and B);
        -- Opera?ia XOR (btnR = 1)
        elsif btnR = '1' then
            C <= A xor B;
        end if;
    end process;
end behavior;
