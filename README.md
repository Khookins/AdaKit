# My Ada Learning Experience
## Exposition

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
    -- variables go here
  begin
    -- logic goes here
  end MyFunction;

end MyClass;
```

Pretty cool if you ask me.

You also might of seen some other stuff there, for example the `procedure` keyword. Procedure's replace void type functions, so if it doesn't return anything, you make it a `procedure` instead of a `function`. Function syntax is pretty similar to what you see above, you can see what that looks like in some of the proper code in this repo.

Along with that, you might see the `begin` keyword. This is because variables and return type are declared at the start of the function. The `begin` keyword seperates the declaration from the logic. Think of it as "here is where the function logic ***begins***".

## Subprogram Independency

It is now the point in time where I have realised that bodies of code inside of files can be formed in many different ways. You see, the examples above show the usage of a package, as I have already explained. The thing is, that is not the only way to have other code files. In fact, its far from that, as packages are only used in specific instances it turns out.

Subprograms, as in **Procedures** and **Functions**, can be stored in a `.adb` file completely independantly. No Specifications, No Package wrapped around it, entirely by itself. This has may have also brought up the question of multiple Subprograms inside of one file, and this is infact possible in the format I just explained (Which I will go more depth into in a second), and additionally is also the only way you can have other Subprograms in your Main file, as it cannot be a package as far as I am aware.

It turns out that the Subprogram declaration sector (the part that comes after the `is` keyword but before the `begin` keyword), is more than what meets the eye. Sure, the basic extent of this area is for declaring the variables used inside the Subprogram, but it can do a lot more than *just* variables. You can actually put almost anything in there, as long as its not raw logic.

What I mean by that, is that as long as its outputting to some variable or something similar, its essentially allowed, or if its something that isn't really a variable, but has a similar purpose as one.
For example, you can put other child Subprograms inside of this Subprogram declaration, which is then scoped to only that Subprogram. It's essentially the same as defining a function inside a function in something like C#, but since this is Ada, and things that are defined like variables go in this special section, so do Subprograms.

So if we were to use C# as a translation for what all I just said, essentially Ada allows functions to be stored independantly in files, and to use things like functions in those independent function files, you define those as child functions. Pretty Neat.

You might be thinking, what is the point of allowing all of this? Well, say you make yourself a Utility function that your codebase uses, but its a singular function. In something like C#, well, you would have to make an entire class to store that function, or if you put it in another class, well that could be confusing as a bunch of things are referencing a function in another class that has nothing to do with it. Ada solves this with what I just explained, as why need a full class wrapper for a singular subprogram?

You can actually see me fully implementing this in my own code, specifically in these two commits, being [Commit-a3dbccd](https://github.com/Khookins/AdaKit/commit/a3dbccd6c920739d9a8394989e0d4abb2a642c77) and [Commit-fc50ad5](https://github.com/Khookins/AdaKit/commit/fc50ad5ef1ccc13023d0e287207773d9073cd4b2). Check them out if you want to see what I just explained in practice.

I would say more here, but this readme is starting to get a bit long, so instead, maybe take a look at some of my code, or if you wanna learn Ada yourself, check out this [intro to ada course](https://learn.adacore.com/courses/intro-to-ada/index.html)!
