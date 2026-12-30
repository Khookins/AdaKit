with Ada.Strings.Fixed;
with GNAT.OS_Lib;
with Command_Runner;

package body Web_Client is

   function Get_Page (URL : String; Max_Timeout : Positive := 30) return String
   is
      Converted_Timeout : constant String :=
        Ada.Strings.Fixed.Trim (Max_Timeout'Image, Ada.Strings.Both);

      Arguments : GNAT.OS_Lib.Argument_List :=
        (new String'("--silent"),
         new String'("--show-error"),
         new String'("--fail"),
         new String'("--location"),
         new String'("--max-time"),
         new String'(Converted_Timeout),
         new String'("--url"),
         new String'(URL));
   begin
      return Command_Runner.Run ("curl", Arguments);
   exception
      when Command_Runner.Command_Failed =>
         raise Invalid_URL;
   end Get_Page;

end Web_Client;
