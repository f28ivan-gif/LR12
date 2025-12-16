var
  filetext, tempfile: text;
  line: string;
begin
  assign(filetext, 'C:\Users\bayer\Desktop\ЛР_12\text6.txt');
  assign(tempfile, 'C:\Users\bayer\Desktop\ЛР_12\text6_temp.txt');
  
  reset(filetext);
  rewrite(tempfile);
  
  while not eof(filetext) do
  begin
    readln(filetext, line);
    if line <> '' then
      writeln(tempfile, line);
  end;
  
  close(filetext);
  close(tempfile);

  DeleteFile('C:\Users\bayer\Desktop\ЛР_12\text6.txt');
  RenameFile('C:\Users\bayer\Desktop\ЛР_12\text6_temp.txt', 'C:\Users\bayer\Desktop\ЛР_12\text6.txt');
  
  writeln('Все пустые строки удалены из файла!');
end.

