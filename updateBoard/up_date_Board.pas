program up_date_Board_debug;

const
    BOARD_SIZE = 6;
    EMPTY = ' ';
    VERTICAL = 1;
    HORIZONTAL = 2;
    DIAGONAL = 3;

type
    Coordinate = record // Define Coordinate type
        x, y : integer;
    end;

    PuzzleWord = record // Define PuzzleWord type
        vocab : string;
        coor : Coordinate;
        orientation : integer;
        used : boolean;
    end;

    BoardArray = array[1..BOARD_SIZE, 1..BOARD_SIZE] of char;  // Define BoardArray type
    PuzzleWordArray = array[1..100] of PuzzleWord;   // Define PuzzleWordArray type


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

function updateBoard(board : BoardArray; word : PuzzleWord) : BoardArray;
var
    i : integer;
begin
    writeln('word.vocab = ', word.vocab);
    writeln('word.orientation = ', word.orientation);
    writeln('word.coor.x = ', word.coor.x);
    writeln('word.coor.y = ', word.coor.y);
    if word.orientation = VERTICAL then
        for i := 1 to length(word.vocab) do
            board[word.coor.x][word.coor.y + i - 1] := word.vocab[i]
    else if word.orientation = HORIZONTAL then
        for i := 1 to length(word.vocab) do
            board[word.coor.x + i - 1][word.coor.y] := word.vocab[i]
    else if word.orientation = DIAGONAL then
        for i := 1 to length(word.vocab) do
            board[word.coor.x + i - 1][word.coor.y + i - 1] := word.vocab[i];
    updateBoard := board;
end;


var
    board : BoardArray;
    puzzle_word_array : PuzzleWordArray;
    word_file_count, i : integer;

begin
    // Initialize puzzle_word_array with some contents
    puzzle_word_array[1].vocab := 'apple';
    puzzle_word_array[1].coor.x := 2;
    puzzle_word_array[1].coor.y := 1;
    puzzle_word_array[1].orientation := VERTICAL;
    puzzle_word_array[1].used := false;

    puzzle_word_array[2].vocab := 'eat';
    puzzle_word_array[2].coor.x := 4;
    puzzle_word_array[2].coor.y := 1;
    puzzle_word_array[2].orientation := HORIZONTAL;
    puzzle_word_array[2].used := false;

    puzzle_word_array[3].vocab := 'test';
    puzzle_word_array[3].coor.x := 3;
    puzzle_word_array[3].coor.y := 1;
    puzzle_word_array[3].orientation := DIAGONAL;
    puzzle_word_array[3].used := false;

    word_file_count := 3;

    board := initializeBoard(board);
    writeln('Before:');
    printBoard(board);

    for i := 1 to word_file_count do
        board := updateBoard(board, puzzle_word_array[i]);

    writeln('After:');
    printBoard(board);
end.
