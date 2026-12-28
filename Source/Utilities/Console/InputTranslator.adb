with Ada.Text_IO;

package body InputTranslator is

   function TranslateNumber (Prompt : String) return Number is
   begin
      Ada.Text_IO.Put_Line (Prompt);
      declare
         Response : constant String := Ada.Text_IO.Get_Line;
      begin
         begin
            return Number'Value (Response);
         exception
            when Constraint_Error =>
               Ada.Text_IO.Put_Line ("Invalid Input Recieved");
               raise;
         end;
      end;
   end TranslateNumber;

end InputTranslator;
