package Web_Client is

   Request_Failed : exception;

   function Get_Page
     (URL : String; Max_Timeout : Positive := 30) return String;

end Web_Client;
