with Ada.Text_IO;

package body Input_Translator is

   function Translate_Number (Prompt : String) return Number is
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
   end Translate_Number;

end Input_Translator;
