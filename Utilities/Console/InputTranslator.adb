with Ada.Text_IO;

package body InputTranslator is

   function TranslateInteger (Prompt : String) return Integer is
   begin
      Ada.Text_IO.Put_Line (Prompt);
      declare
         Response : constant String := Ada.Text_IO.Get_Line;
      begin
         begin
            declare
               Result : constant Integer := Integer'Value (Response);
            begin
               return Result;
            end;
         exception
            when Constraint_Error =>
               Ada.Text_IO.Put_Line ("Invalid Input Recieved");
               raise;
         end;
      end;
   end TranslateInteger;

end InputTranslator;
