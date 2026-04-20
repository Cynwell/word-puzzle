program fillBoard_debug;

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

    WordStatus = record // Define WordStatus type
        word : PuzzleWord;
        found : boolean;
    end;

    CommonCharacter = record    // Define CommonCharacter type
        character : char;
        pos_1, pos_2 : integer;
    end;

    PuzzleWordArray = array[1..100] of PuzzleWord;  // Define PuzzleWordArray type
    WordStatusArray = array[1..100] of WordStatus;  // Define WordStatusArray type
    CommonCharacterArray = array[1..10000] of CommonCharacter; // Define CommonCharacterArray type
    BoardArray = array[1..BOARD_SIZE, 1..BOARD_SIZE] of char;  // Define BoardArray type

function shuffleArrayElements(puzzle_word_array : PuzzleWordArray; word_file_count : integer) : PuzzleWordArray; // ok
var
    // i is for looping through the whole array, indicating which elements to be swapped
    // j is for randomly selecting an element in the array for swapping
    // tmp acts as a temporary memory to store contents to be replaced
    i, j: integer;
    tmp : PuzzleWord;

begin
    for i := 1 to word_file_count do
    begin
        // Randomly generate an index to be swapped
        j := random(word_file_count) + 1;

        // Swap arr[i] and arr[j]
        tmp := puzzle_word_array[i];
        puzzle_word_array[i] := puzzle_word_array[j];
        puzzle_word_array[j] := tmp;

        // Assign the shuffled array to the function to return results
        shuffleArrayElements := puzzle_word_array;
    end;
end;

function shuffleCommonCharacterArrayElements(common_character_array : CommonCharacterArray; common_character_array_count : integer) : CommonCharacterArray;
var
    // i is for looping through the whole array, indicating which elements to be swapped
    // j is for randomly selecting an element in the array for swapping
    // tmp acts as a temporary memory to store contents to be replaced
    i, j: integer;
    tmp : CommonCharacter;

begin
    for i := 1 to common_character_array_count do
    begin
        // Randomly generate an index to be swapped
        j := random(common_character_array_count) + 1;

        // Swap arr[i] and arr[j]
        tmp := common_character_array[i];
        common_character_array[i] := common_character_array[j];
        common_character_array[j] := tmp;

        // Assign the shuffled array to the function to return results
        shuffleCommonCharacterArrayElements := common_character_array;
    end;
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

function findCommonCharacters(word_1, word_2 : PuzzleWord; var common_character_array_count : integer) : CommonCharacterArray; // ok
var
    word_1_index, word_2_index : integer;
    data : CommonCharacter;
begin
    common_character_array_count := 0;
    for word_1_index := 1 to length(word_1.vocab) do
        for word_2_index := 1 to length(word_2.vocab) do
            if word_1.vocab[word_1_index] = word_2.vocab[word_2_index] then
            begin
                data.character := word_1.vocab[word_1_index];
                data.pos_1 := word_1_index;
                data.pos_2 := word_2_index;
                common_character_array_count := common_character_array_count + 1;
                findCommonCharacters[common_character_array_count] := data;
            end;
end;

function calculateCoordinate(word_1, word_2 : PuzzleWord; common_character : CommonCharacter) : Coordinate;
{
    calculate the starting coordiante of word_2, based on word_1 starting coordinate and their common characters position information.
}
var
    x, y : integer;
begin
    
    x := word_1.coor.x; // Retrieve starting x from word 1
    y := word_1.coor.y; // Retrieve starting y from word 1

    if word_1.orientation = VERTICAL then // Calculate the common character coordinate on the board (by displacement)
        y := y + common_character.pos_1 - 1
    else if word_1.orientation = HORIZONTAL then
        x := x + common_character.pos_1 - 1
    else if word_1.orientation = DIAGONAL then
    begin
        x := x + common_character.pos_1 - 1;
        y := y + common_character.pos_1 - 1;
    end;

    if word_2.orientation = VERTICAL then // Calculate the common character coordinate on the board (by displacement)
        y := y - common_character.pos_2 + 1
    else if word_2.orientation = HORIZONTAL then
        x := x - common_character.pos_2 + 1
    else if word_2.orientation = DIAGONAL then
    begin
        x := x - common_character.pos_2 + 1;
        y := y - common_character.pos_2 + 1;
    end;

    calculateCoordinate.x := x;
    calculateCoordinate.y := y;
end;


function fillBoard(var board : BoardArray; var puzzle_word_array : PuzzleWordArray; puzzle_word_array_count : integer; var word_status_array_count : integer) : WordStatusArray;
{
    Fill the board using randomly selected words from puzzle_word_array.
    Input:
        board, puzzle_word_array
    Output (no output, but will change the following variables):
        board : a board with some words being filled into it
        puzzle_word_array : an array with some of its contents being changed, i.e. coordinate, orientation, used.
    Return:
        word_status_array : an array which contains the word and its found status.
}
const
    MAX_FAIL_TIMES = 10;

var
    i, word_index_i, word_index_j, trial_count, orientation_trial_count, common_character_array_count, common_character_index : integer;
    coor : Coordinate;
    common_character_array : CommonCharacterArray;
    valid_word : WordStatus;
    word_status_array : WordStatusArray;
    valid_combination : boolean;

begin
    // initialize the fillBoard WordStatusArray
    for i := 1 to 100 do
        fillBoard[i].found := false;

    word_status_array_count := 0;

    for word_index_i := 1 to puzzle_word_array_count do // word 1
        if not puzzle_word_array[word_index_i].used then
        begin
            trial_count := 1;

            while ((trial_count <= MAX_FAIL_TIMES) and (not puzzle_word_array[word_index_i].used)) do
            begin
                coor.x := random(BOARD_SIZE);
                coor.y := random(BOARD_SIZE);
                puzzle_word_array[word_index_i].coor := coor;
                puzzle_word_array[word_index_i].orientation := random(3) + 1;

                if checkAvailability(board, puzzle_word_array[word_index_i]) then
                begin
                    puzzle_word_array[word_index_i].used := true;
                    board := updateBoard(board, puzzle_word_array[word_index_i]);
                    valid_word.word := puzzle_word_array[word_index_i];
                    valid_word.found := false;
                    word_status_array_count := word_status_array_count + 1;
                    word_status_array[word_status_array_count] := valid_word;
                end
                else
                    trial_count := trial_count + 1;
            end;

            for word_index_j := 1 to puzzle_word_array_count do
                if ((word_index_i <> word_index_j) and (not puzzle_word_array[word_index_j].used)) then
                begin
                    common_character_array := findCommonCharacters(puzzle_word_array[word_index_i], puzzle_word_array[word_index_j], common_character_array_count);
                    common_character_array := shuffleCommonCharacterArrayElements(common_character_array, common_character_array_count);

                    valid_combination := false;
                    common_character_index := 1;

                    while ((not valid_combination) and ((common_character_index) <= common_character_array_count)) do
                    begin
                        orientation_trial_count := 1;
                        while ((not valid_combination) and (orientation_trial_count <= 5)) do
                        begin
                            puzzle_word_array[word_index_j].orientation := random(3) + 1;  // First calculate starting coordinate of word 2, according to pos_2 and orientation. Return coordinate.
                            puzzle_word_array[word_index_j].coor := calculateCoordinate(puzzle_word_array[word_index_i], puzzle_word_array[word_index_j], common_character_array[common_character_index]);   // Calculate coordinate according to word 1, word 2 and common character array
                            valid_combination := checkAvailability(board, puzzle_word_array[word_index_j]);  // Check availability of putting word 2 on the board, and return the result to valid_combination.
                            if not valid_combination then
                                orientation_trial_count := orientation_trial_count + 1;
                        end;
                        if not valid_combination then
                            common_character_index := common_character_index + 1;
                    end;    
                    if valid_combination then
                    begin
                        puzzle_word_array[word_index_j].used := true;
                        board := updateBoard(board, puzzle_word_array[word_index_j]);
                        valid_word.word := puzzle_word_array[word_index_j];
                        valid_word.found := false;
                        word_status_array_count := word_status_array_count + 1;
                        word_status_array[word_status_array_count] := valid_word;
                    end;
                end;
        end;
    fillBoard := word_status_array;
end;

var
    puzzle_word_array : PuzzleWordArray;
    word_status_array : WordStatusArray;

    board : BoardArray;
    i, word_file_count, word_status_array_count : integer;

begin
    randomize;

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
    puzzle_word_array := shuffleArrayElements(puzzle_word_array, word_file_count);
    word_status_array := fillBoard(board, puzzle_word_array, word_file_count, word_status_array_count);
    
    printBoard(board);
    for i := 1 to word_status_array_count do
    begin
        writeln('---------');
        writeln('word_status_array[', i, '].word.vocab = ', word_status_array[i].word.vocab);
        writeln('word_status_array[', i, '].word.coor.x = ', word_status_array[i].word.coor.x);
        writeln('word_status_array[', i, '].word.coor.y = ', word_status_array[i].word.coor.y);
        writeln('word_status_array[', i, '].word.orientation = ', word_status_array[i].word.orientation);
        writeln('word_status_array[', i, '].word.used = ', word_status_array[i].word.used);
        writeln('word_status_array[', i, '].found = ', word_status_array[i].found);
        writeln('---------');
        writeln;
    end;
end.
