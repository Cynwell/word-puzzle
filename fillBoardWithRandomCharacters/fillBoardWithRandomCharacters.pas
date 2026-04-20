program fillBoardWithRandomCharacters_debug;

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

    PuzzleWordArray = array[1..100] of PuzzleWord;  // Define PuzzleWordArray type
    BoardArray = array[1..BOARD_SIZE, 1..BOARD_SIZE] of char;  // Define BoardArray type


procedure initializeBoard(var board : BoardArray);
{
    Initialize the board by filling every elements on the board as empty, or space.
    Input:
        board: An uninitialized board
    Return:
        An initialized board
}
var
    i, j : integer;

begin
    for i := 1 to BOARD_SIZE do
        for j := 1 to BOARD_SIZE do
            board[i][j] := EMPTY;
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

function fillBoardWithRandomCharacters(board : BoardArray) : BoardArray;
{
    Fill empty spaces on the board with random characters.
    Input:
        board: A board with words on it, but also with some empty spaces.
    Return:
        A board where all empty spaces are replaced by random characters.
}
var
    i, j : integer;
begin
    for i := 1 to BOARD_SIZE do
        for j := 1 to BOARD_SIZE do
            if board[i][j] = EMPTY then
               board[i][j] := chr(random(26) + 65); // Randomly generate upper case english letters
    fillBoardWithRandomCharacters := board;
end;


var
    puzzle_word_array : PuzzleWordArray;
    board : BoardArray;
    i, word_file_count : integer;

begin
    randomize;

    // Initialize puzzle_word_array with some contents
    puzzle_word_array[1].vocab := 'apple';
    puzzle_word_array[1].coor.x := 2;
    puzzle_word_array[1].coor.y := 1;
    puzzle_word_array[1].orientation := VERTICAL;
    puzzle_word_array[1].used := false;

    puzzle_word_array[2].vocab := 'eat';
    puzzle_word_array[2].coor.x := 4;
    puzzle_word_array[2].coor.y := 4;
    puzzle_word_array[2].orientation := HORIZONTAL;
    puzzle_word_array[2].used := false;

    puzzle_word_array[3].vocab := 'test';
    puzzle_word_array[3].coor.x := 3;
    puzzle_word_array[3].coor.y := 1;
    puzzle_word_array[3].orientation := DIAGONAL;
    puzzle_word_array[3].used := false;

    word_file_count := 3;

    initializeBoard(board);
    writeln('After initializing the board:');
    printBoard(board);

    for i := 1 to word_file_count do
        board := updateBoard(board, puzzle_word_array[i]);
    writeln('After filling in generated words to the board:');
    printBoard(board);

    board := fillBoardWithRandomCharacters(board);
    writeln('After filling in random characters to empty spaces of the board:');
    printBoard(board);
end.
