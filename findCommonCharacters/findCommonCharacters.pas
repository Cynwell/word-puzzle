program findCommonCharacters_debug;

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

    CommonCharacter = record    // Define CommonCharacter type
        character : char;
        pos_1, pos_2 : integer;
    end;

    CommonCharacterArray = array[1..10000] of CommonCharacter; // Define CommonCharacterArray type


function findCommonCharacters(word_1, word_2 : PuzzleWord; var common_character_array_count : integer) : CommonCharacterArray;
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


var
   word_1, word_2 : PuzzleWord;
   common_character_array : CommonCharacterArray;
   i, common_character_array_count : integer;

begin
    word_1.vocab := 'apple';
    word_1.coor.x := 3;
    word_1.coor.y := 1;
    word_1.orientation := VERTICAL;
    word_1.used := false;

    word_2.vocab := 'pineapple';
    word_2.coor.x := 4;
    word_2.coor.y := 1;
    word_2.orientation := HORIZONTAL;
    word_2.used := false;

    writeln('word_1.vocab = ', word_1.vocab);
    writeln('word_2.vocab = ', word_2.vocab);

    common_character_array := findCommonCharacters(word_1, word_2, common_character_array_count);

    for i := 1 to common_character_array_count do
    begin
        writeln('common_character_array[', i, '].character = ', common_character_array[i].character);
        writeln('common_character_array[', i, '].pos_1 = ', common_character_array[i].pos_1);
        writeln('common_character_array[', i, '].pos_2 = ', common_character_array[i].pos_2);
    end;
end.
