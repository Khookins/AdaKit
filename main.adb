with Ada.Text_IO;
with fib;

procedure Main is
   value  : Natural := 21;
   result : Natural;
begin
   result := fib.Fib_Sequence (value);
   Ada.Text_IO.Put_Line (result'Image);
end Main;
