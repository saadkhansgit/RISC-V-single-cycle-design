library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity cpu_single_cycle is
    Port (
        clk   : in STD_LOGIC;
        reset : in STD_LOGIC;

        pc_out        : out STD_LOGIC_VECTOR(31 downto 0);
        instr_out     : out STD_LOGIC_VECTOR(31 downto 0);
        alu_out       : out STD_LOGIC_VECTOR(31 downto 0);
        writeback_out : out STD_LOGIC_VECTOR(31 downto 0);
        reg_out1      : out STD_LOGIC_VECTOR(31 downto 0);
        reg_out2      : out STD_LOGIC_VECTOR(31 downto 0)
    );
end cpu_single_cycle;

architecture Structural of cpu_single_cycle is

    ------------------------------------------------
    -- PC SIGNALS
    ------------------------------------------------
    signal pc, pc_plus4, next_pc : STD_LOGIC_VECTOR(31 downto 0);

    ------------------------------------------------
    -- INSTRUCTION
    ------------------------------------------------
    signal instr : STD_LOGIC_VECTOR(31 downto 0);

    signal rs1, rs2, rd : STD_LOGIC_VECTOR(4 downto 0);
    signal opcode       : STD_LOGIC_VECTOR(6 downto 0);
    signal funct3       : STD_LOGIC_VECTOR(2 downto 0);
    signal funct7       : STD_LOGIC_VECTOR(6 downto 0);

    ------------------------------------------------
    -- CONTROL SIGNALS
    ------------------------------------------------
    signal RegWrite, ALUSrc, MemRead, MemWrite, MemToReg, Branch : STD_LOGIC;
    signal ALUOp : STD_LOGIC_VECTOR(1 downto 0);
    signal ALUCtrl : STD_LOGIC_VECTOR(2 downto 0);

    ------------------------------------------------
    -- REGISTER FILE
    ------------------------------------------------
    signal readdata1, readdata2 : STD_LOGIC_VECTOR(31 downto 0);

    ------------------------------------------------
    -- IMMEDIATE
    ------------------------------------------------
    signal imm : STD_LOGIC_VECTOR(31 downto 0);

    ------------------------------------------------
    -- ALU
    ------------------------------------------------
    signal alu_result, alu_input2 : STD_LOGIC_VECTOR(31 downto 0);
    signal Zero : STD_LOGIC;

    ------------------------------------------------
    -- MEMORY
    ------------------------------------------------
    signal mem_read_data : STD_LOGIC_VECTOR(31 downto 0);

    ------------------------------------------------
    -- WRITEBACK INTERNAL FIX (IMPORTANT)
    ------------------------------------------------
    signal write_data_internal : STD_LOGIC_VECTOR(31 downto 0);

    ------------------------------------------------
    -- BRANCH
    ------------------------------------------------
    signal branch_target : STD_LOGIC_VECTOR(31 downto 0);
    signal PCSrc         : STD_LOGIC;

begin

    ------------------------------------------------
    -- PC + 4
    ------------------------------------------------
    pc_plus4 <= std_logic_vector(unsigned(pc) + 4);

    ------------------------------------------------
    -- CONTROL UNIT
    ------------------------------------------------
    ctrl: entity work.control_unit
    port map (
        opcode   => opcode,
        RegWrite => RegWrite,
        ALUSrc   => ALUSrc,
        MemRead  => MemRead,
        MemWrite => MemWrite,
        MemToReg => MemToReg,
        Branch   => Branch,
        ALUOp    => ALUOp
    );

    ------------------------------------------------
    -- ALU CONTROL
    ------------------------------------------------
    alu_ctrl: entity work.alu_control
    port map (
        ALUOp   => ALUOp,
        funct3  => funct3,
        funct7  => funct7,
        ALUCtrl => ALUCtrl
    );

    ------------------------------------------------
    -- INSTRUCTION MEMORY
    ------------------------------------------------
    imem: entity work.Memory4K
    port map (
        clk  => clk,
        we   => '0',
        re   => '1',
        addr => pc,
        din  => (others => '0'),
        dout => instr
    );

    opcode <= instr(6 downto 0);
    rd     <= instr(11 downto 7);
    funct3 <= instr(14 downto 12);
    rs1    <= instr(19 downto 15);
    rs2    <= instr(24 downto 20);
    funct7 <= instr(31 downto 25);

    ------------------------------------------------
    -- REGISTER FILE (FIXED)
    ------------------------------------------------
    rf: entity work.reg_file
    port map (
        clk        => clk,
        reg_write  => RegWrite,
        rs1        => rs1,
        rs2        => rs2,
        rd         => rd,
        write_data => write_data_internal,
        read_data1 => readdata1,
        read_data2 => readdata2
    );

    ------------------------------------------------
    -- IMMEDIATE GENERATOR
    ------------------------------------------------
    imm_gen: entity work.immGen
    port map (
        instr => instr,
        imm   => imm
    );

    ------------------------------------------------
    -- ALU INPUT MUX
    ------------------------------------------------
    alu_mux: entity work.mux2x1_32
    port map (
        A   => readdata2,
        B   => imm,
        sel => ALUSrc,
        Y   => alu_input2
    );

    ------------------------------------------------
    -- ALU
    ------------------------------------------------
    alu_inst: entity work.alu
    port map (
        A      => readdata1,
        B      => alu_input2,
        ALUCtrl=> ALUCtrl,
        Result => alu_result,
        Zero   => Zero
    );

    ------------------------------------------------
    -- DATA MEMORY
    ------------------------------------------------
    dmem: entity work.data_memory
    port map (
        clk        => clk,
        MemRead    => MemRead,
        MemWrite   => MemWrite,
        addr       => alu_result,
        write_data => readdata2,
        read_data  => mem_read_data
    );

    ------------------------------------------------
    -- MEM TO REG MUX
    ------------------------------------------------
    wb_mux: entity work.mux2x1_32
    port map (
        A   => alu_result,
        B   => mem_read_data,
        sel => MemToReg,
        Y   => write_data_internal
    );

    ------------------------------------------------
    -- BRANCH ADDER
    ------------------------------------------------
    branch_add: entity work.branch_adder
    port map (
        pc         => pc,
        imm        => imm,
        branch_out => branch_target
    );

    ------------------------------------------------
    -- PCSrc
    ------------------------------------------------
    PCSrc <= Branch AND Zero;

    ------------------------------------------------
    -- PC MUX
    ------------------------------------------------
    pcmux: entity work.pc_mux
    port map (
        pc_plus4      => pc_plus4,
        branch_target => branch_target,
        PCSrc         => PCSrc,
        next_pc       => next_pc
    );

    ------------------------------------------------
    -- PC REGISTER
    ------------------------------------------------
    process(clk, reset)
    begin
        if reset = '1' then
            pc <= (others => '0');
        elsif rising_edge(clk) then
            pc <= next_pc;
        end if;
    end process;

    ------------------------------------------------
    -- OUTPUTS
    ------------------------------------------------
    pc_out        <= pc;
    instr_out     <= instr;
    alu_out       <= alu_result;
    reg_out1      <= readdata1;
    reg_out2      <= readdata2;
    writeback_out <= write_data_internal;

end Structural;