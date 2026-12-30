with GNAT.Expect;

package body Command_Runner is

   function Run
     (Command   : String;
      Arguments : in out GNAT.OS_Lib.Argument_List;
      Input     : String := "") return String
   is
      Status : aliased Integer := 0;

      procedure Free_Arguments is
      begin
         for Argument of Arguments loop
            GNAT.OS_Lib.Free (Argument);
         end loop;
      end Free_Arguments;
   begin
      declare
         Output : constant String :=
           GNAT.Expect.Get_Command_Output
             (Command, Arguments, Input, Status'Access, True);
      begin
         Free_Arguments;

         if Status /= 0 then
            raise Command_Failed with Output;
         end if;

         return Output;
      end;

   exception
      when GNAT.Expect.Invalid_Process =>
         Free_Arguments;
         raise Command_Failed with "Couldn't start " & Command;
   end Run;

end Command_Runner;
