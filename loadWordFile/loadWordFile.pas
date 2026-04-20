program loadWordFile_debug;

type
    Coordinate = record // Define Coordinate type
        x, y : integer;
    end;

    PuzzleWord = record // Define PuzzleWord type
        vocab : string;
        coor : Coordinate;
        orientation : string;
        used : boolean;
    end;

    PuzzleWordArray = array[1..100] of PuzzleWord;  // Define PuzzleWordArray type


procedure loadWordFile(filename : string; var puzzle_word_array : PuzzleWordArray; var word_file_count : integer);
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
    word_file_count := 0;
    while not eof(infile) do
    begin
        word_file_count := word_file_count + 1;
        readln(infile, puzzle_word_array[word_file_count].vocab);
        puzzle_word_array[word_file_count].used := false;
    end;
    close(Infile);
end;


var
    puzzle_word_array : PuzzleWordArray;
    i, word_file_count : integer;

begin
    loadWordFile('word_file.txt', puzzle_word_array, word_file_count);
    writeln('Number of words in the word file = ', word_file_count);
    for i := 1 to word_file_count do
        writeln(puzzle_word_array[i].vocab);
end.
