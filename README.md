# My Ada Learning Experience
## Exposition
Hello AdaKittens! (Yes, I'm calling you that now)

This project contains the code I'm making while learning the programming language Ada. For some extra info, the reason I chose this language is because its quite unique. A very important language, yet also equally niche. Without it, we would be at a major loss, but you don't go about your everyday life thinking about it, infact essentially the opposite.

You see, Ada is incredibly strict, and is quite strongly typed. This can make Ada hard to learn and use on a day-to-day basis, but this is also its primary strength. (For the record, its primary strength is how its strongly typed and strict, not that its hard to code)

For this reason, Ada is used in many things including Aviation and Aeronautics. Yep, you heard that right. This is the aeroplane and spaceship coding language. Well, for some of them atleast. I'm not fully sure if every plane and rocket runs on Ada, but I definitely know some of them do.

So why did I choose this language? Well, in the region of coding we are in right now, there a tons of different languages I could try to add to my skillset. C-family languages like Rust and Java, or even more data oriented programming languages like SQL and Wolfram. If I wanted to, I could go straight into the deep end and learn Assembly. The thing is, there is a lot of languages, so if I wanted to learn something new, why not choose something niche while also giving a reasonable challenge? 

## The Basics
So, what is it actually like? Well, as a start, the syntax is kinda like a weird mix between Python and a typical C-family language. Like Python, scope is purely defined by indentation. However, things like line-ender semicolons are also present, a common C-family feature. 

Additionally, Ada requires a project file to compile, which is similar to a CMake file and how those are used. Along with that, like C-family languages, classes outside of your main file require a header file.

External classes are setup in this format called **Packages**. The class header is stored in a `.ads` file (which stands for "Ada Specifications"), and the class functionality is stored in a `.adb` (which stands for "Ada Body"), which is also what the main script is stored in.

As an example, a basic packaged class would look like this:

Specifications:
```
package MyClass is

  procedure MyFunction is

end MyClass;
```

Body:
```
package body MyClass is

  procedure MyFunction is
  begin
    -- logic goes here
  end MyFunction;

end MyClass;
```

Pretty cool if you ask me.

You also might of seen some other stuff there, for example the `procedure` keyword. Procedure's replace void type functions, so if it doesn't return anything, you make it a `procedure` instead of a `function`. Function syntax is pretty similar to what you see above, you can see what that looks like in some of the proper code in this repo.

Along with that, you might see the `begin` keyword. This is because variables and return type are declared at the start of the function. The `begin` keyword seperates the declaration from the logic. Think of it as "here is where the function logic ***begins***".

I would say more here, but this readme is starting to get a bit long, so instead, maybe take a look at some of my code, or if you wanna learn Ada yourself, check out this [intro to ada course](https://learn.adacore.com/courses/intro-to-ada/index.html)!
