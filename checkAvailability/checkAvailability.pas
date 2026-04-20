program checkAvailability_debug;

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
    PuzzleWordArray = array[1..100] of PuzzleWord;  // Define PuzzleWordArray type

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

function checkAvailability(board : BoardArray; word : PuzzleWord) : boolean;
var
    correct_format, empty_cell_available, within_boundary, bad_intersection : boolean;
    i, j : integer;

begin
    correct_format := false;
    if (((1 <= word.coor.x) and (word.coor.x <= BOARD_SIZE)) and ((1 <= word.coor.y) and (word.coor.y <= BOARD_SIZE))) then
        correct_format := true;

    // Check whether the board is full or not
    empty_cell_available := false;
    for i := 1 to BOARD_SIZE do
        for j := 1 to BOARD_SIZE do
            if board[i][j] = EMPTY then
                empty_cell_available := true;
    
    within_boundary := false;
    if word.orientation = VERTICAL then
    begin
        if (word.coor.y + length(word.vocab) - 1 <= BOARD_SIZE) then
            within_boundary := true
    end
    else if word.orientation = HORIZONTAL then
    begin
        if (word.coor.x + length(word.vocab) - 1 <= BOARD_SIZE) then
            within_boundary := true
    end
    else if word.orientation = DIAGONAL then
    begin
        if ((word.coor.x + length(word.vocab) - 1 <= BOARD_SIZE) and (word.coor.y + length(word.vocab) - 1 <= BOARD_SIZE)) then
            within_boundary := true
    end
    else
        writeln('Error in the function checkAvailability()!');
    
    bad_intersection := false;
    if word.orientation = VERTICAL then
    begin
        i := 1;
        while ((i <= length(word.vocab)) and (not bad_intersection)) do
        begin
            if board[word.coor.x][word.coor.y + i - 1] = EMPTY then
                i := i + 1
            else if board[word.coor.x][word.coor.y + i - 1] = word.vocab[i] then
                i := i + 1
            else
                bad_intersection := true;
        end;
    end
    else if word.orientation = HORIZONTAL then
    begin
        i := 1;
        while ((i <= length(word.vocab)) and (not bad_intersection)) do
        begin
            if board[word.coor.x + i - 1][word.coor.y] = EMPTY then
                i := i + 1
            else if board[word.coor.x + i - 1][word.coor.y] = word.vocab[i] then
                i := i + 1
            else
                bad_intersection := true;
        end;
    end
    else if word.orientation = DIAGONAL then
    begin
        i := 1;
        while ((i <= length(word.vocab)) and (not bad_intersection)) do
        begin
            if board[word.coor.x + i - 1][word.coor.y + i - 1] = EMPTY then
                i := i + 1
            else if board[word.coor.x + i - 1][word.coor.y + i - 1] = word.vocab[i] then
                i := i + 1
            else
                bad_intersection := true;
        end;
    end;
    writeln('correct_format = ', correct_format);
    writeln('empty_cell_available = ', empty_cell_available);
    writeln('within_boundary = ', within_boundary);
    writeln('bad_intersction = ', bad_intersection);
    if (((correct_format and empty_cell_available) and within_boundary) and (not bad_intersection)) then
        checkAvailability := true
    else
        checkAvailability := false;
end;

var
    board : BoardArray;
    puzzle_word_array : PuzzleWordArray;
    word_file_count, i : integer;
    result : boolean;
begin
    // Initialize puzzle_word_array with some contents
    puzzle_word_array[1].vocab := 'apple';
    puzzle_word_array[1].coor.x := 3;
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
    printBoard(board);

    for i := 1 to word_file_count do
    begin
        writeln('------------');
        writeln('puzzle_word_array[', i, '].vocab = ', puzzle_word_array[i].vocab);
        writeln('puzzle_word_array[', i, '].coor.x = ', puzzle_word_array[i].coor.x);
        writeln('puzzle_word_array[', i, '].coor.y = ', puzzle_word_array[i].coor.y);
        writeln('puzzle_word_array[', i, '].orientation = ', puzzle_word_array[i].orientation);
        writeln('puzzle_word_array[', i, '].used = ', puzzle_word_array[i].used);

        result := checkAvailability(board, puzzle_word_array[i]);
        writeln('checkAvailability() result: ', result);
        writeln('------------');
        writeln;
    end;
end.
