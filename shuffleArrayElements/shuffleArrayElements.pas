program shuffleArrayElements_debug;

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

    PuzzleWordArray = array[1..100] of PuzzleWord;  // Define PuzzleWordArray type

function shuffleArrayElements(puzzle_word_array : PuzzleWordArray; word_file_count : integer) : PuzzleWordArray;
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

var
    i : integer;
    puzzle_word_array : PuzzleWordArray;
    word_file_count : integer;

begin
    // Initialize puzzle_word_array with some contents
    puzzle_word_array[1].vocab := 'apple';
    puzzle_word_array[1].coor.x := 2;
    puzzle_word_array[1].coor.y := 1;
    puzzle_word_array[1].orientation := VERTICAL;
    puzzle_word_array[1].used := false;

    puzzle_word_array[2].vocab := 'eat';
    puzzle_word_array[2].coor.x := 1;
    puzzle_word_array[2].coor.y := 1;
    puzzle_word_array[2].orientation := HORIZONTAL;
    puzzle_word_array[2].used := false;

    puzzle_word_array[3].vocab := 'test';
    puzzle_word_array[3].coor.x := 3;
    puzzle_word_array[3].coor.y := 1;
    puzzle_word_array[3].orientation := DIAGONAL;
    puzzle_word_array[3].used := false;

    word_file_count := 3;

    randomize;

    writeln('Puzzle word array before shuffling:');
    for i := 1 to word_file_count do
        writeln(puzzle_word_array[i].vocab);
    writeln;

    puzzle_word_array := shuffleArrayElements(puzzle_word_array, word_file_count);

    writeln('Puzzle word array after shuffling:');
    for i := 1 to word_file_count do
        writeln(puzzle_word_array[i].vocab);
end.
