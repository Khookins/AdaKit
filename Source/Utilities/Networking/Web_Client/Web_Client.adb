with Ada.Strings.Fixed;
with Ada.Exceptions;
with GNAT.OS_Lib;
with Command_Runner;

package body Web_Client is

   User_Agent : constant String := "Ada Web Client";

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
         new String'("--user-agent"),
         new String'(User_Agent),
         new String'("--url"),
         new String'(URL));
   begin
      return Command_Runner.Run ("curl.exe", Arguments);
   exception
      when Error : Command_Runner.Command_Failed =>
         raise Request_Failed with Ada.Exceptions.Exception_Message (Error);
   end Get_Page;

end Web_Client;
