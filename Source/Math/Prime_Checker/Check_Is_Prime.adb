with Ada.Numerics.Elementary_Functions;

function Check_Is_Prime (Value : Positive) return Boolean is
   package Math renames Ada.Numerics.Elementary_Functions;

   function Get_Root (Number : Positive) return Positive is
      Converted_Number : constant Float := Float (Number);
      Number_Root      : constant Float := Math.Sqrt (Converted_Number);
      Floored_Number   : constant Float := Float'Floor (Number_Root);
   begin
      return Positive (Floored_Number);
   end Get_Root;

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
end Check_Is_Prime;
