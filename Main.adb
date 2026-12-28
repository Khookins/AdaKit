with Ada.Text_IO;
with InputTranslator;
with Fib;

procedure Main is
   value  : constant Natural :=
     InputTranslator.TranslateInteger ("Put in a number:");
   result : Natural;
begin
   result := Fib.Fib_Sequence (value);
   Ada.Text_IO.Put_Line (result'Image);
end Main;
