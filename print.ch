Print "MFinputs/" instead of "/path/to/MFinputs/" to log file and terminal.

@x
if (term_offset+length(name) > max_print_line-2) print_ln();
else if ((term_offset > 0)||(file_offset > 0)) print_char(' ');
print_char('(');incr(open_parens);slow_print(name);update_terminal;
@y
int name_offset = 0;
if (length(name) >= length(MF_area) &&
    strncmp(str_pool+str_start[name], str_pool+str_start[MF_area], length(MF_area)) == 0)
  name_offset = length(MF_area) - strlen("MFinputs/");
str_room(length(name)-name_offset);
for (int j=str_start[name]+name_offset; j<=str_start[name+1]-1; j++) append_char(so(str_pool[j]));
str_number printed_name=make_string();
if (term_offset+length(printed_name) > max_print_line-2) print_ln();
else if ((term_offset > 0)||(file_offset > 0)) print_char(' ');
print_char('(');incr(open_parens);slow_print(printed_name);update_terminal;
flush_string(printed_name);
@z
