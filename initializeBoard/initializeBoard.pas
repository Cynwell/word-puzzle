program initializeBoard_debug;

const
    BOARD_SIZE = 6;
    EMPTY = ' ';

type
    BoardArray = array [1..BOARD_SIZE, 1..BOARD_SIZE] of char;

var
    board : BoardArray;

procedure printBoard(board : BoardArray);
var
    i, j : integer;

begin
    {Generating columns names}
    write('     ');
    for i := 1 to BOARD_SIZE do
        write(chr(65 + i - 1), '   ');
    writeln;

    {Generating the head part of the board with style}
    write('   +');
    for i := 1 to BOARD_SIZE * 4 - 1 do
        write('-');
    writeln('+');

    {Generating the middle part of the board with style}
    for j := 1 to BOARD_SIZE do
    begin
        write(j:2, ' | ');
        for i := 1 to BOARD_SIZE do
            write(board[i][j],  ' | ');
        writeln;
        if (j < BOARD_SIZE)
        then begin
            write('    ');
            for i := 1 to BOARD_SIZE do
                write('----');
            writeln;
        end;
    end;

    {Generating the bottom part of the board with style}
    write('   +');
    for i := 1 to BOARD_SIZE * 4 - 1 do
        write('-');
    writeln('+');
end;

function initializeBoard(board : BoardArray) : BoardArray;
var
    i, j : integer;

begin
    writeln('Filling empty spaces on the board with random characters');
    for i := 1 to BOARD_SIZE do
        for j := 1 to BOARD_SIZE do
            board[i][j] := EMPTY;
    initializeBoard := board;
end;

begin
    writeln('Before initialization (There may be some random contents in the array):');
    printBoard(board);
    writeln;

    board := initializeBoard(board);

    writeln('After initialization (Filling every empty cell with space characters):');
    printBoard(board);
end.
