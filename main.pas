program ICTSBA;
uses crt; // for clrscr clear screen function

const
    BOARD_SIZE = 6;
    EMPTY = ' ';
    VERTICAL = 1;
    HORIZONTAL = 2;
    DIAGONAL = 3;
    MAX_WORD_COUNT = 100;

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

procedure loadWordFile(filename : string; var puzzle_word_array : PuzzleWordArray; var puzzle_word_array_count : integer); // ok
{
    Load the word file into the program.
    (Bonus 1): Perform file existence checking. If the specified file does not exist, how to prevent the program from crashing?
    (Bonus 2): Performn file content checking. If the file content is empty or the format is not correct, how to prevent the program from crashing?
    Input:
        filename: The filename of the text file which contains words.
    Return:
        loadWordFile: A PuzzleWord array which contains PuzzleWord type variables.
}
var
   infile : text;

begin
    // Read words from the text file, and initialize the puzzle_word_array
    assign(infile, filename);
    reset(infile);
    puzzle_word_array_count := 0;
    while not eof(infile) do
    begin
        puzzle_word_array_count := puzzle_word_array_count + 1;
        readln(infile, puzzle_word_array[puzzle_word_array_count].vocab);
        puzzle_word_array[puzzle_word_array_count].vocab := UpCase(puzzle_word_array[puzzle_word_array_count].vocab);
        puzzle_word_array[puzzle_word_array_count].used := false;
    end;
    close(Infile);
end;

function shuffleArrayElements(puzzle_word_array : PuzzleWordArray; puzzle_word_array_count : integer) : PuzzleWordArray; // ok
var
    // i is for looping through the whole array, indicating which elements to be swapped
    // j is for randomly selecting an element in the array for swapping
    // tmp acts as a temporary memory to store contents to be replaced
    i, j: integer;
    tmp : PuzzleWord;

begin
    for i := 1 to puzzle_word_array_count do
    begin
        // Randomly generate an index to be swapped
        j := random(puzzle_word_array_count) + 1;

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

procedure initializeBoard(var board : BoardArray); // ok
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

function checkAvailability(board : BoardArray; word : PuzzleWord) : boolean; // ok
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
    if (((correct_format and empty_cell_available) and within_boundary) and (not bad_intersection)) then
        checkAvailability := true
    else
        checkAvailability := false;
end;

function updateBoard(board : BoardArray; word : PuzzleWord) : BoardArray; // ok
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

function calculateCoordinate(word_1, word_2 : PuzzleWord; common_character : CommonCharacter) : Coordinate; // ok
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

function fillBoard(var board : BoardArray; var puzzle_word_array : PuzzleWordArray; puzzle_word_array_count : integer; var word_status_array_count : integer) : WordStatusArray; // ok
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

function fillBoardWithRandomCharacters(board : BoardArray) : BoardArray; // ok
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

procedure printBoard(board : BoardArray); // ok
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

procedure displayProgressBar(word_status_array : WordStatusArray; word_status_array_count : integer); // ok
{
    To display progress bar on the console output for users to check their progress.
    Input:
        word_status_array: This array uses the column 'found' to represent whether the word has been found by the user or not.
                           By counting no. of True in 'found' column, we could get how many words have been found.
                           By counting the length of the word_status_array, we could know how many words are present in the board.
}
var
    total_words_count, found_words_count, i : integer;
begin
    write('Progress: ');
    total_words_count := word_status_array_count;
    found_words_count := 0;
    for i := 1 to total_words_count do
        if word_status_array[i].found then
            found_words_count := found_words_count + 1;
    

    { adding on-screen conversations to make the program more user-friendy and alive }
    if found_words_count = total_words_count then
        write('Congratulation! You''ve got all the words! ')
    else if (found_words_count >= total_words_count div 2) then
            write('Good job! ')
        else
            write('Try your best! ');
    writeln(found_words_count, '/', total_words_count);
end;

// procedure displayMark(word_status_array : WordStatusArray);
// // Skip this procedure for now. If still have time, finish this procedure.
// var
//    score:integer;
//    found_word_list: array[1..100] of string;
//    found_words_count:integer;
//    total_words_count;integer;
// begin
//    write('Your score: ');
//    {how to add one mark when the user found a word?} {no need to add mark here. The proecedure should just display mark according to input only.}
// end;

function isEnglishCharacter(ch : char) : boolean; // ok
begin
    if ((('A' <= ch) and (ch <= 'Z')) or (('a' <= ch) and (ch <= 'z'))) then
        isEnglishCharacter := true
    else
        isEnglishCharacter := false;
end;

function isNumericCharacter(ch : char) : boolean; // ok
begin
    if ((('0' <= ch) and (ch <= '9'))) then
        isNumericCharacter := true
    else
        isNumericCharacter := false;
end;

function checkUserInput(response : string) : boolean; // ok
{
    To check whether the user input is valid or not. If valid, return true, else return false.
}
var
    i, err : integer;
    english_character : char;
    within_range, english_character_exist, only_one_english_character, first_or_last_digit, within_board : boolean;
begin
    within_range := true;
    for i := 1 to length(response) do    // a loop to loop every character to make sure they're either english characters or numberic characters only
        if not (isEnglishCharacter(response[i]) or isNumericCharacter(response[i])) then // to check whether all of them are within ord('A') to ord('Z'), or ord('a') to ord('z') range, or within ord('0') to ord('9') range
            within_range := false;

    english_character_exist := false;
    only_one_english_character := false;
    for i := 1 to length(response) do   // a loop to check every character of the string to make sure only 1 character exists in the response
    begin
        if (isEnglishCharacter(response[i]) and (not english_character_exist)) then // if it is the first time to see an english character. If not english character exists, it will not trigger these statements to change 'only_one_english_character' to true
        begin
           english_character_exist := true;
           only_one_english_character := true;
        end
        else if (isEnglishCharacter(response[i]) and english_character_exist) then // not the first time to see an english character, probably the second or the third time, which is invalid
             only_one_english_character := false;
    end;

    // now there should be only one english character exists in the response. Check whether the english character exists at the first character or the last character. eg '11A' is valid, 'A11' is valid. '1A1' is invalid.
    if (isEnglishCharacter(response[1]) or isEnglishCharacter(response[length(response)])) then
       first_or_last_digit := true
    else
       first_or_last_digit := false;

    within_board := false; // maybe also need to check whether the integers part starts with 1, not 0
    if isEnglishCharacter(response[1]) then
    begin
       val(copy(response, 2, length(response) - 1), i, err);
       english_character := response[1];
    end
    else
    begin
       val(copy(response, 1, length(response) - 1), i, err);
       english_character := response[length(response)];
    end;

    if (((1 <= i) and (i <= BOARD_SIZE)) and (('A' <= upCase(english_character)) and (upCase(english_character) <= chr(65 + BOARD_SIZE - 1)))) then
        within_board := true;

    {
    writeln('within_range = ', within_range);
    writeln('english_character_exist = ', english_character_exist);
    writeln('only_one_english_character = ', only_one_english_character);
    writeln('first_or_last_digit = ', first_or_last_digit);
    writeln('within_board = ', within_board);
    writeln('i = ', i);
    writeln('err = ', err);
    writeln('english_character = ', english_character);
    }

    if (((within_range and only_one_english_character) and first_or_last_digit) and within_board) then
        checkUserInput := true
    else
        checkUserInput := false;
end;

function checkWordExistenceAndUpdateStatus(var word_status_array : WordStatusArray; word_status_array_count : integer; start_coordinate, end_coordinate : Coordinate) : boolean; // ok
{
    To check word existence, and update word status if it is a correct catch.
}
var
    found_word : boolean;
    i, x, y : integer;
begin
    found_word := false;
    for i := 1 to word_status_array_count do
    begin
        if ((word_status_array[i].word.coor.x = start_coordinate.x) and (word_status_array[i].word.coor.y = start_coordinate.y)) then   // use start_coordinate to see whether it matches any word coordinate in word_status_array.
        begin
            case (word_status_array[i].word.orientation) of  // compute the actual ending coordinate
                VERTICAL: begin // compute the coordinate for the last character of the word.
                            x := word_status_array[i].word.coor.x;
                            y := word_status_array[i].word.coor.y + length(word_status_array[i].word.vocab) - 1;
                        end;
                HORIZONTAL: begin
                            x := word_status_array[i].word.coor.x + length(word_status_array[i].word.vocab) - 1;
                            y := word_status_array[i].word.coor.y;
                        end;
                DIAGONAL: begin // DIAGONAL
                            x := word_status_array[i].word.coor.x + length(word_status_array[i].word.vocab) - 1;
                            y := word_status_array[i].word.coor.y + length(word_status_array[i].word.vocab) - 1;
                        end;
            end;
            if ((x = end_coordinate.x) and (y = end_coordinate.y)) then // compare whether actual ending coordinate is same as end_coordinate entered by the user
            begin    
                found_word := true;
                word_status_array[i].found := true; // update word status
            end;
        end;
    end;
    if found_word then
        checkWordExistenceAndUpdateStatus := true
    else
        checkWordExistenceAndUpdateStatus := false;
end;

procedure quitGame(); // ok
{
    display quit game screen
}
begin
    clrScr;
    writeln('Bravo! You''ve solved the puzzle! Bye!');
    // display some message
end;

function getCoordinate(response : string) : Coordinate; // ok
{
    This function accepts user response, then auto-correct the format, and return the position on board using Coordinate type.
}
var
    x, y, err : integer;
    coor : Coordinate;
begin
    // retrieve x, y from response.
    if (isEnglishCharacter(response[1]))
    then begin
        x := ord(upCase(response[1])) - ord('A') + 1;
        val(copy(response, 2, length(response)-2+1), y, err);
    end
    else begin // the english chaacter is at the last character
        x := ord(upCase(response[length(response)])) - ord('A') + 1;
        val(copy(response, 1, length(response)-1), y, err);
    end;
    coor.x := x;
    coor.y := y;
    getCoordinate := coor;
end;

function getFoundWordCount(word_status_array : WordStatusArray; word_status_array_count : integer) : integer;
var
    i : integer;
begin
    getFoundWordCount := 0;
    for i := 1 to word_status_array_count do
        if word_status_array[i].found then
            getFoundWordCount := getFoundWordCount + 1;
end;

procedure hacker(word_status_array : WordStatusArray; word_status_array_count : integer);
var
    i : integer;
begin
    for i := 1 to word_status_array_count do
    begin
        writeln('word_status_array[', i, '].word.vocab = ', word_status_array[i].word.vocab);
        writeln('word_status_array[', i, '].word.coor.x = ', word_status_array[i].word.coor.x);
        writeln('word_status_array[', i, '].word.coor.y = ', word_status_array[i].word.coor.y);
        writeln('word_status_array[', i, '].word.orientation = ', word_status_array[i].word.orientation);
        writeln('word_status_array[', i, '].word.used = ', word_status_array[i].word.used);
        writeln('word_status_array[', i, '].found = ', word_status_array[i].found);
        writeln;
    end;

end;

var
    puzzle_word_array : PuzzleWordArray;
    word_status_array : WordStatusArray;

    board : BoardArray;
    puzzle_word_array_count, word_status_array_count, found_word_count : integer;
    quit_game, found_word, hacker_mode : boolean;
    response_1, response_2, response_3 : string;
    start_coordinate, end_coordinate : Coordinate;

begin
    randomize;
    loadWordFile('word_file.txt', puzzle_word_array, puzzle_word_array_count);
    puzzle_word_array := shuffleArrayElements(puzzle_word_array, puzzle_word_array_count);
    initializeBoard(board);
    word_status_array := fillBoard(board, puzzle_word_array, puzzle_word_array_count, word_status_array_count);
    board := fillBoardWithRandomCharacters(board);
    
    clrScr;
    writeln('To enable hacker mode, type anything and press <ENTER>.');
    writeln('To disable hacker mode, directly press <ENTER>.');
    writeln;
    write('Hacker mode ON? ');
    readln(response_1);
    if (response_1 = '') then
        hacker_mode := false
    else
        hacker_mode := true;
    quit_game := false;
    repeat
        clrScr;
        if (hacker_mode) then
            hacker(word_status_array, word_status_array_count);
        printBoard(board);
        displayProgressBar(word_status_array, word_status_array_count);

        write('Start position? ');
        readln(response_1);
        write('End position? ');
        readln(response_2);
        if (checkUserInput(response_1) and checkUserInput(response_2)) then
        begin
            start_coordinate := getCoordinate(response_1);  // find the corresponding word on word_status_array using coordinate.
            end_coordinate := getCoordinate(response_2);
            found_word := checkWordExistenceAndUpdateStatus(word_status_array, word_status_array_count, start_coordinate, end_coordinate);
            if found_word then
                writeln('Congrats! You''ve found a new word!') // print a congrats to having found a new word message.
            else
                writeln('Oops! A wrong catch!'); // else print not found word message.
        end
        else
            writeln('Invalid input for start and end position!'); // print invalid input for start and end position!

        found_word_count := getFoundWordCount(word_status_array, word_status_array_count);
        if (found_word_count < word_status_array_count) then
        begin
            write('Do you want to continue playing (''N'' to quit)? ');
            readln(response_3);
        end;
        if (((response_3 = 'N') or (response_3 = 'n')) or (found_word_count = word_status_array_count)) then
            quit_game := true;
    until quit_game;
    quitGame();    // display quit game screen
    writeln('Press <ENTER> to quit the game');
    readln;
end.
