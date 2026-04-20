program checkUserInput_debug;

const
    BOARD_SIZE = 6;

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

function checkUserInput(response : string) : boolean;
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

var
    response : string;
    result : boolean;
begin
    repeat
        write('Please input something: ');
        readln(response);
        result := checkUserInput(response);
        if result then
            writeln('Your input is valid.')
        else
            writeln('Your input is invalid.');
        writeln;
    until 0 > 1;
end.
