<section class='break'>

## Appendix A: Setup and Install

The way you install Elixir is different on each operating system. It would be very nice if we could all agree on the One True Way™ to install software, but alas, we do not. So below are the three major operating systems and their installation instructions, for your convenience.

- [Mac OS X](#mac-install)
- [Windows Install](#windows-install)
- [Linux Install](#linux-install)

<section>

### Code Editor

In this book you're going to need to have something to edit code with. I recommend [Visual Studio Code](https://code.visualstudio.com/) because it is easy-to-use and works across all the major operating systems. You should install it now.

</section>

<section>

### macOS

There's some [official instructions on how to install Elixir](https://elixir-lang.org/install.html#mac-os-x) but they're missing one key step: installing either Homebrew or Macports first.

Homebrew and Macports are tools that help installing software packages on macOS. Homebrew is the more modern option, and so that's the one I would really recommend using here.

To install Homebrew, copy the line from [Homebrew's homepage](https://brew.sh/) into your Terminal and run it. If you don't know where to find your Terminal, it's located in the Applications directory → Utilities → Terminal.

Once you've run that command to install Homebrew and it has finished, then run this one to install Elixir:

<pre><code>brew install elixir</code></pre>

</section>

<section>

### Windows Install

Windows is by far the easiest to install Elixir on. The [official Elixir install guide](https://elixir-lang.org/install.html#windows) recommends using the Elixir installer. All you have to do is to download it, click next a couple of times and then finish once and Elixir should be installed.

</section>

<section>

### Linux Install

There are too many varieties of Linux to list here, so instead I will link to the [official Elixir installation instructions for Linux](https://elixir-lang.org/install.html#unix-and-unix-like). Follow those to get Elixir installed on your Linux operating system.

</section>

<section>

### Verifying Elixir is installed

No matter how you installed Elixir, verifying it is installed is done the same way across all operating systems. To verify that Elixir was installed correctly, run this command:

<pre><code>elixir -v</code></pre>

If this command says something like this:

<pre><code class='hljs text'>{{ site.erlang_version }}

Elixir {{site.elixir_version}}</code></pre>

Then that means Elixir has been successfully installed.

</section>

</section>
