with Ada.Text_IO;
with InputTranslator;
with Fib;

procedure Main is
   function TranslateNatural is new InputTranslator.TranslateNumber (Natural);
   value  : constant Natural := TranslateNatural ("Put in a number:");
   result : Natural;
begin
   result := Fib.Fib_Sequence (value);
   Ada.Text_IO.Put_Line (result'Image);
end Main;
