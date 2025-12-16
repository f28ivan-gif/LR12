var
  filetext: text;
  s: string;
begin
  write('Введите строку для добавления: ');
  readln(s);
  assign(filetext, 'C:\Users\bayer\Desktop\ЛР_12\text3.txt');
  append(filetext);
  writeln(filetext, s);
  close(filetext);
  writeln('Строка добавлена в конец файла!');
end.

