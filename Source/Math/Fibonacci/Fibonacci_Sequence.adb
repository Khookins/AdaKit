with Ada.Text_IO;

function Fibonacci_Sequence (Fibonacci_Number : Natural) return Natural is
   Last_Sum : Natural := 0;
   Curr_Sum : Positive := 1;
begin
   if Fibonacci_Number = 0 then
      return 0;
   end if;

   for I in 2 .. Fibonacci_Number loop
      declare
         Temp_Sum : constant Positive := Curr_Sum;
      begin
         begin
            Curr_Sum := Last_Sum + Curr_Sum;
            Last_Sum := Temp_Sum;
         exception
            when Constraint_Error =>
               Ada.Text_IO.Put_Line
                 ("Fibonacci Number went past integer bounds");
               return 0;
         end;
      end;
   end loop;

   return Curr_Sum;
end Fibonacci_Sequence;
