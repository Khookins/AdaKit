with Ada.Numerics.Elementary_Functions;

package body Prime_Checker is

   package Math renames Ada.Numerics.Elementary_Functions;

   function Get_Root (Value : Positive) return Positive is
      Converted_Value : constant Float := Float (Value);
      Value_Root      : constant Float := Math.Sqrt (Converted_Value);
      Floored_Value   : constant Float := Float'Floor (Value_Root);
   begin
      return Positive (Floored_Value);
   end Get_Root;

   function Is_Prime (Value : Positive) return Boolean is
      Starting_Divisor : constant Positive := 2;
      Square_Root      : constant Positive := Get_Root (Value);
   begin
      if Value <= 1 then
         return False;
      end if;

      for Divisor in Starting_Divisor .. Square_Root loop
         declare
            Division_Remainder : constant Natural := Value mod Divisor;
         begin
            if Division_Remainder = 0 then
               return False;
            end if;
         end;
      end loop;

      return True;
   end Is_Prime;

end Prime_Checker;
