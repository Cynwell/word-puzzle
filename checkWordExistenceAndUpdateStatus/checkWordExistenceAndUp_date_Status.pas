program checkWordExistenceAndUpdateStatus_debug;

const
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

    WordStatusArray = array[1..100] of WordStatus;  // Define WordStatusArray type


function checkWordExistenceAndUpdateStatus(var word_status_array : WordStatusArray; word_status_array_count : integer; start_coordinate, end_coordinate : Coordinate) : boolean;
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


var
    word_status_array : WordStatusArray;
    start_coordinate, end_coordinate : Coordinate;
    i, word_status_array_count : integer;

begin
    // Initialize puzzle_word_array with some contents
    word_status_array[1].word.vocab := 'apple';
    word_status_array[1].word.coor.x := 3;
    word_status_array[1].word.coor.y := 1;
    word_status_array[1].word.orientation := VERTICAL;
    word_status_array[1].word.used := true;
    word_status_array[1].found := false;

    word_status_array[2].word.vocab := 'eat';
    word_status_array[2].word.coor.x := 4;
    word_status_array[2].word.coor.y := 1;
    word_status_array[2].word.orientation := HORIZONTAL;
    word_status_array[2].word.used := true;
    word_status_array[2].found := false;

    word_status_array[3].word.vocab := 'test';
    word_status_array[3].word.coor.x := 3;
    word_status_array[3].word.coor.y := 1;
    word_status_array[3].word.orientation := DIAGONAL;
    word_status_array[3].word.used := true;
    word_status_array[3].found := false;

    word_status_array_count := 3;

    writeln('Before:');
    for i := 1 to 3 do
    begin
        writeln('word_status_array[', i, '].word.vocab = ', word_status_array[i].word.vocab);
        writeln('word_status_array[', i, '].word.coor.x = ', word_status_array[i].word.coor.x);
        writeln('word_status_array[', i, '].word.coor.y = ', word_status_array[i].word.coor.y);
        writeln('word_status_array[', i, '].word.orientation = ', word_status_array[i].word.orientation);
        writeln('word_status_array[', i, '].word.used = ', word_status_array[i].word.used);
        writeln('word_status_array[', i, '].found = ', word_status_array[i].found);
    end;
    writeln();

    start_coordinate.x := 3;
    start_coordinate.y := 1;
    end_coordinate.x := 3;
    end_coordinate.y := 5;
    checkWordExistenceAndUpdateStatus(word_status_array, word_status_array_count, start_coordinate, end_coordinate);

    writeln('After:');
    for i := 1 to 3 do
    begin
        writeln('word_status_array[', i, '].word.vocab = ', word_status_array[i].word.vocab);
        writeln('word_status_array[', i, '].word.coor.x = ', word_status_array[i].word.coor.x);
        writeln('word_status_array[', i, '].word.coor.y = ', word_status_array[i].word.coor.y);
        writeln('word_status_array[', i, '].word.orientation = ', word_status_array[i].word.orientation);
        writeln('word_status_array[', i, '].word.used = ', word_status_array[i].word.used);
        writeln('word_status_array[', i, '].found = ', word_status_array[i].found);
    end;
    writeln();

end.
