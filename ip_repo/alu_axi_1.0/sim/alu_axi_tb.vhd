-- Testbench for the alu_axi IP: AXI4-Lite slave plus the ALU.
-- Writes A, B and the opcode the way the firmware does, then checks
-- OUT (result, carry, overflow) and the LED port.
-- Each operation has the flagged case, the no-flag case, and the
-- case from the Circuitos Lógicos Programables testbench.

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
library STD;
use STD.ENV.FINISH;

entity alu_axi_tb is
end entity;

architecture sim of alu_axi_tb is

	-- Register map, byte offsets. OUT packs result[3:0], carry[4], overflow[5].
	constant ADDR_CTRL : std_logic_vector(31 downto 0) := x"00000000";
	constant ADDR_A    : std_logic_vector(31 downto 0) := x"00000004";
	constant ADDR_B    : std_logic_vector(31 downto 0) := x"00000008";
	constant ADDR_OUT  : std_logic_vector(31 downto 0) := x"0000000C";

	-- Opcode in CTRL[1:0].
	constant OP_ADD : std_logic_vector(1 downto 0) := "00";
	constant OP_SUB : std_logic_vector(1 downto 0) := "01";
	constant OP_MUL : std_logic_vector(1 downto 0) := "10";
	constant OP_SHL : std_logic_vector(1 downto 0) := "11";

	-- Every AXI4-Lite pin of the slave.
	signal aclk     : std_logic := '0';
	signal aresetn  : std_logic := '0';
	signal awaddr   : std_logic_vector(3 downto 0) := (others => '0');
	signal awvalid  : std_logic := '0';
	signal awready  : std_logic;
	signal wdata    : std_logic_vector(31 downto 0) := (others => '0');
	signal wstrb    : std_logic_vector(3 downto 0) := (others => '0');
	signal wvalid   : std_logic := '0';
	signal wready   : std_logic;
	signal bresp    : std_logic_vector(1 downto 0);
	signal bvalid   : std_logic;
	signal bready   : std_logic := '0';
	signal araddr   : std_logic_vector(3 downto 0) := (others => '0');
	signal arvalid  : std_logic := '0';
	signal arready  : std_logic;
	signal rdata    : std_logic_vector(31 downto 0);
	signal rresp    : std_logic_vector(1 downto 0);
	signal rvalid   : std_logic;
	signal rready   : std_logic := '0';
	signal led      : std_logic_vector(3 downto 0);

	component alu_axi_v1_0 is
		port(
			LED           : out std_logic_vector(3 downto 0);
			s_axi_aclk    : in  std_logic;
			s_axi_aresetn : in  std_logic;
			s_axi_awaddr  : in  std_logic_vector(3 downto 0);
			s_axi_awprot  : in  std_logic_vector(2 downto 0);
			s_axi_awvalid : in  std_logic;
			s_axi_awready : out std_logic;
			s_axi_wdata   : in  std_logic_vector(31 downto 0);
			s_axi_wstrb   : in  std_logic_vector(3 downto 0);
			s_axi_wvalid  : in  std_logic;
			s_axi_wready  : out std_logic;
			s_axi_bresp   : out std_logic_vector(1 downto 0);
			s_axi_bvalid  : out std_logic;
			s_axi_bready  : in  std_logic;
			s_axi_araddr  : in  std_logic_vector(3 downto 0);
			s_axi_arprot  : in  std_logic_vector(2 downto 0);
			s_axi_arvalid : in  std_logic;
			s_axi_arready : out std_logic;
			s_axi_rdata   : out std_logic_vector(31 downto 0);
			s_axi_rresp   : out std_logic_vector(1 downto 0);
			s_axi_rvalid  : out std_logic;
			s_axi_rready  : in  std_logic
		);
	end component;

	function int_str(n : integer) return string is
		variable tmp : integer := n;
		variable s   : string(1 to 4) := (others => ' ');
		variable pos : integer := 4;
	begin
		if n <= 0 then
			return "0";
		end if;
		while tmp > 0 and pos > 0 loop
			s(pos) := character'val(character'pos('0') + (tmp mod 10));
			tmp := tmp / 10;
			pos := pos - 1;
		end loop;
		return s(pos + 1 to 4);
	end function;

	function bit_str(b : std_logic) return string is
	begin
		if b = '1' then
			return "1";
		else
			return "0";
		end if;
	end function;

begin

	dut : alu_axi_v1_0
		port map(
			LED           => led,       -- 4-bit result, same as OUT[3:0]
			s_axi_aclk    => aclk,
			s_axi_aresetn => aresetn,   -- active-low
			-- Write address channel. awprot stays at normal access.
			s_axi_awaddr  => awaddr,
			s_axi_awprot  => "000",
			s_axi_awvalid => awvalid,
			s_axi_awready => awready,
			-- Write data channel. All four byte strobes are enabled.
			s_axi_wdata   => wdata,
			s_axi_wstrb   => wstrb,
			s_axi_wvalid  => wvalid,
			s_axi_wready  => wready,
			-- Write response channel.
			s_axi_bresp   => bresp,
			s_axi_bvalid  => bvalid,
			s_axi_bready  => bready,
			-- Read address channel.
			s_axi_araddr  => araddr,
			s_axi_arprot  => "000",
			s_axi_arvalid => arvalid,
			s_axi_arready => arready,
			-- Read data channel. rdata is the only value we compare.
			s_axi_rdata   => rdata,
			s_axi_rresp   => rresp,
			s_axi_rvalid  => rvalid,
			s_axi_rready  => rready
		);

	-- 100 MHz clock.
	aclk_gen : process
	begin
		aclk <= '0';
		wait for 5 ns;
		aclk <= '1';
		wait for 5 ns;
	end process;

	stim : process
		variable errors     : integer := 0;
		variable checks     : integer := 0;
		variable before     : integer;
		variable got        : std_logic_vector(31 downto 0);
		variable got_out    : std_logic_vector(31 downto 0);
		variable exp_out    : std_logic_vector(31 downto 0);
		variable before_out : std_logic_vector(31 downto 0);

		procedure fail(msg : in string) is
		begin
			report "FAIL  " & msg severity error;
			errors := errors + 1;
		end procedure;

		-- One AXI4-Lite write. Address and data are presented together.
		procedure axi_write(
			addr : in std_logic_vector(31 downto 0);
			data : in std_logic_vector(31 downto 0)
		) is
		begin
			wait until rising_edge(aclk);
			awaddr  <= addr(3 downto 0);
			awvalid <= '1';
			wdata   <= data;
			wstrb   <= x"F";
			wvalid  <= '1';
			bready  <= '1';
			wait until rising_edge(aclk);
			while not (awready = '1' and wready = '1') loop
				wait until rising_edge(aclk);
			end loop;
			wait until rising_edge(aclk);
			awvalid <= '0';
			wvalid  <= '0';
			while bvalid /= '1' loop
				wait until rising_edge(aclk);
			end loop;
			if bresp /= "00" then
				fail("write BRESP");
			end if;
			wait until rising_edge(aclk);
			bready <= '0';
		end procedure;

		-- One AXI4-Lite read. Samples rdata one delta after rvalid.
		procedure axi_read(
			addr : in  std_logic_vector(31 downto 0);
			data : out std_logic_vector(31 downto 0)
		) is
		begin
			wait until rising_edge(aclk);
			araddr  <= addr(3 downto 0);
			arvalid <= '1';
			rready  <= '1';
			wait until rising_edge(aclk);
			while arready /= '1' loop
				wait until rising_edge(aclk);
			end loop;
			wait until rising_edge(aclk);
			while rvalid /= '1' loop
				wait until rising_edge(aclk);
			end loop;
			wait for 1 ns;
			data := rdata;
			if rresp /= "00" then
				fail("read RRESP");
			end if;
			arvalid <= '0';
			wait until rising_edge(aclk);
			rready <= '0';
		end procedure;

		-- Write A, then B, then CTRL. Check the LED and OUT only.
		procedure check_case(
			name       : in string;
			op         : in std_logic_vector(1 downto 0);
			a          : in std_logic_vector(3 downto 0);
			b          : in std_logic_vector(3 downto 0);
			exp_result : in std_logic_vector(3 downto 0);
			exp_carry  : in std_logic;
			exp_ovf    : in std_logic
		) is
		begin
			before := errors;
			exp_out := (others => '0');
			exp_out(3 downto 0) := exp_result;
			exp_out(4) := exp_carry;
			exp_out(5) := exp_ovf;

			axi_write(ADDR_A, x"0000000" & a);
			axi_write(ADDR_B, x"0000000" & b);
			axi_write(ADDR_CTRL, x"0000000" & "00" & op);

			wait for 1 ns;
			checks := checks + 1;
			if led /= exp_result then
				fail(name & " LED");
			end if;

			axi_read(ADDR_OUT, got_out);
			checks := checks + 1;
			if got_out /= exp_out then
				fail(name & " OUT");
			end if;

			if errors = before then
				report "PASS  " & name
					& "  result=" & int_str(to_integer(unsigned(exp_result)))
					& " carry=" & bit_str(exp_carry)
					& " overflow=" & bit_str(exp_ovf);
			end if;
		end procedure;

	begin
		for i in 1 to 4 loop
			wait until rising_edge(aclk);
		end loop;
		aresetn <= '1';
		for i in 1 to 4 loop
			wait until rising_edge(aclk);
		end loop;

		-- Add. 9 and 9 are -7 and -7 in 4-bit two's complement.
		check_case("add 9 9", OP_ADD, "1001", "1001", "0010", '1', '1');
		check_case("add 2 3", OP_ADD, "0010", "0011", "0101", '0', '0');
		check_case("add 4 5", OP_ADD, "0100", "0101", "1001", '0', '1');

		-- Subtract. Carry is forced to 0 by the ALU.
		check_case("sub 1 8", OP_SUB, "0001", "1000", "1001", '0', '1');
		check_case("sub 5 3", OP_SUB, "0101", "0011", "0010", '0', '0');
		check_case("sub 3 5", OP_SUB, "0011", "0101", "1110", '0', '0');

		-- Multiply. Carry is forced to 0. Overflow means the product left 4 bits.
		check_case("mul 4 4", OP_MUL, "0100", "0100", "0000", '0', '1');
		check_case("mul 2 3", OP_MUL, "0010", "0011", "0110", '0', '0');
		check_case("mul 4 3", OP_MUL, "0100", "0011", "1100", '0', '1');

		-- Arithmetic shift left. B is ignored.
		check_case("shl 8 0",  OP_SHL, "1000", "0000", "0000", '1', '1');
		check_case("shl 2 0",  OP_SHL, "0010", "0000", "0100", '0', '0');
		check_case("shl 15 0", OP_SHL, "1111", "0000", "1110", '1', '0');

		-- OUT is read-only: a write must leave the ALU result in place.
		axi_read(ADDR_OUT, before_out);
		axi_write(ADDR_OUT, x"FFFFFFFF");
		axi_read(ADDR_OUT, got);
		checks := checks + 1;
		if got /= before_out then
			fail("OUT read-only");
		else
			report "PASS  escritura a OUT ignorada (registro solo lectura)";
		end if;

		report "---------------------------------------------------------";
		if errors = 0 then
			report "RESULT: PASS  checks=" & int_str(checks);
		else
			report "RESULT: FAIL  errors=" & int_str(errors) & " checks=" & int_str(checks)
				severity failure;
		end if;
		report "---------------------------------------------------------";
		finish(0);
	end process;

end architecture;
