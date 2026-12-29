package Input_Translator is

   generic
      type Number is range <>;
   function Translate_Number (Prompt : String) return Number;

end Input_Translator;
