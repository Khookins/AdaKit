with Ada.Text_IO;
with Prime_Checker;
with Input_Translator;
with Fibonacci_Sequence;

procedure Main is

   subtype Choice is Integer range 1 .. 2;
   function Translate_Choice is new Input_Translator.Translate_Number (Choice);

   Line_Break  : constant Character := Character'Val (10);
   User_Choice : constant Choice :=
     Translate_Choice
       ("Input an Option:"
        & Line_Break
        & "1. Fibonacci Sequence"
        & Line_Break
        & "2. Prime Checker");

   procedure Fib_Stuff is
      function Translate_Natural is new
        Input_Translator.Translate_Number (Natural);
      Value  : constant Natural := Translate_Natural ("Put in a number:");
      Result : constant Natural := Fibonacci_Sequence (Value);
   begin
      Ada.Text_IO.Put_Line (Result'Image);
   end Fib_Stuff;

   procedure Prime_Stuff is
      function Translate_Positive is new
        Input_Translator.Translate_Number (Positive);
      Value  : constant Positive :=
        Translate_Positive ("Put in a number bigger than 1:");
      Result : constant Boolean := Prime_Checker.Is_Prime (Value);
   begin
      if Result then
         Ada.Text_IO.Put_Line ("That is a Prime Number!");
      else
         Ada.Text_IO.Put_Line ("That is not a Prime Number!");
      end if;
   end Prime_Stuff;

begin
   if User_Choice = 1 then
      Fib_Stuff;
   else
      Prime_Stuff;
   end if;
end Main;
