with Ada.Text_IO;
with Input_Translator;
with Fib;

procedure Main is
   function Translate_Natural is new
     Input_Translator.Translate_Number (Natural);
   Value  : constant Natural := Translate_Natural ("Put in a number:");
   Result : Natural;
begin
   Result := Fib.Fib_Sequence (Value);
   Ada.Text_IO.Put_Line (Result'Image);
end Main;
