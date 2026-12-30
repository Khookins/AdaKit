with GNAT.OS_Lib;

package Command_Runner is

   Command_Failed : exception;

   function Run
     (Command   : String;
      Arguments : in out GNAT.OS_Lib.Argument_List;
      Input     : String := "") return String;
   -- Runs the given command with the provided arguments.
   -- @param Command The program/command's path or name.
   -- @param Arguments A list of arguments to provide to the program/command. (Automatically freed from memory)
   -- @param Input Input to provide to the program.
   -- @return Everything that the program/command outputs in text.
   -- @exception Command_Failed If the program/command fails or had an issue.

end Command_Runner;
