package body fib is

   function Fib_Sequence (Fib_Number : Natural) return Natural is
      Last_Sum : Natural := 0;
      Curr_Sum : Positive := 1;
   begin
      for I in 2 .. Fib_Number loop
         declare
            Temp_Sum : constant Positive := Curr_Sum;
         begin
            Curr_Sum := Last_Sum + Curr_Sum;
            Last_Sum := Temp_Sum;
         end;
      end loop;

      return Curr_Sum;
   end Fib_Sequence;

end fib;
