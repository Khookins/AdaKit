with Ada.Text_IO;
with GNAT.OS_Lib;
with Input_Translator;
with Command_Runner;
with Fibonacci_Sequence;
with Check_Is_Prime;

procedure Main is

   subtype Choice is Integer range 1 .. 3;
   function Translate_Choice is new Input_Translator.Translate_Number (Choice);

   Line_Break  : constant Character := Character'Val (10);
   User_Choice : constant Choice :=
     Translate_Choice
       ("Input an Option:"
        & Line_Break
        & "1. Fibonacci Sequence"
        & Line_Break
        & "2. Prime Checker"
        & Line_Break
        & "3. Demo Command (Will check your git version)");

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
      Result : constant Boolean := Check_Is_Prime (Value);
   begin
      if Result then
         Ada.Text_IO.Put_Line ("That is a Prime Number!");
      else
         Ada.Text_IO.Put_Line ("That is not a Prime Number!");
      end if;
   end Prime_Stuff;

   procedure Command_Stuff is
      Arguments : GNAT.OS_Lib.Argument_List := (1 => new String'("--version"));
   begin
      Ada.Text_IO.Put_Line (Command_Runner.Run ("git", Arguments));
   end Command_Stuff;

begin
   if User_Choice = 1 then
      Fib_Stuff;
   elsif User_Choice = 2 then
      Prime_Stuff;
   else
      Command_Stuff;
   end if;
end Main;
