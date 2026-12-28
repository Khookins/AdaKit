package InputTranslator is

   generic
      type Number is range <>;
   function TranslateNumber (Prompt : String) return Number;

end InputTranslator;
