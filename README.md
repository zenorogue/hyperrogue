# HyperRogue

A puzzle roguelike in the hyperbolic plane. See the [HyperRogue website](http://roguetemple.com/z/hyper.php) for detailed and most up-to-date information.
Compiled executables can be downloaded from [itch.io](https://zenorogue.itch.io/hyperrogue) and from the [HyperRogue website](http://www.roguetemple.com/z/hyper/download.php).

Released under [GNU General Public License, version 2](http://www.gnu.org/licenses/gpl-2.0.html). As such, it comes without any warranty.

If you would like to thank me for HyperRogue, you can support the development by buying paid versions (with more up-to-date content and some social and competitive features), or [in other ways](http://www.roguetemple.com/z/donate.php?id=hyper). 
You can contact me at zeno@attnam.com, or at [my blog](http://zenorogue.blogspot.com/), or via [Twitter](https://twitter.com/ZenoRogue).

## The game ##
You are a lone outsider in a strange, non-Euclidean world. You can move with the numpad, vi keys (hjklyubn), or mouse. You can also skip turns by pressing ".".

As a Rogue, your goal is to collect as many treasures as possible. However, collecting treasures attracts dangerous monsters (on the other hand, killing the monsters allows more treasures to be generated).

You can kill most monsters by moving into them. Similarly, if the monster was next to you at the end of your turn, it would kill you. The game protects you from getting yourself killed accidentally by ignoring moves which lead to instant death (similar to the check rule from Chess).

Ultimately, you will probably run into a situation where monsters surround you. That means that your adventure is over, and you will have to teleport back to the Euclidean world to survive by pressing Escape (quit).

Collecting enough treasure also allows you to find rare magical orbs, which grant you one-time or time-limited special abilities.

The world is a combination of over 60 types of lands. Each land type has specific style (monsters, treasure, magical orbs, terrain features). Collecting treasures only attracts more monsters in lands of the same type, so you can try to collect lots of treasure in several different lands!

Some of these lands are available from the beginning, others can be found only if you have proven yourself (press ESC to know what you should do to access more lands). Ultimately, you will be able to access Hell, and look for the fabulous Orbs of Yendor which are hidden there. Get at least one of them to prove that you are a true winner! Only the best players will be able to face the challenges of Hell, but both the monsters and the challenges associated with the Orbs of Yendor are different than in the rest of the game, so it should be worth it.

You can see tooltips by placing the mouse over stuff. You can also right click to get more information about game objects.

Press v to configure the game. You can also rotate the world by pressing arrow keys, PageUp and PageDn (not numpad). You can center on the PC by pressing Home.

Your scores and other stats about your games are recorded to file hyperrogue.log (in Linux, *~/.hyperrogue.log*). You can save your configuration to file hyperrogue.ini (in Linux, *~/.hyperrogue.ini*).

The surface the game is played on is called a hyperbolic plane. It seems there is just a very small amount of games and other works of art which use hyperbolic geometry (the most well known are some works of M.C.  Escher).

The game dynamically generates new parts of the world as you move. Due to nature of the hyperbolic plane, the chances that you get back to a place where you have been before are very low (unless you go back exactly the same way). See more information about the geometry used [on the blog](http://zenorogue.blogspot.com/2012/03/hyperbolic-geometry-in-hyperbolic-rogue.html).

You can aim for the Orb of Yendor, or you can simply aim for as high score as possible.

## But all of this can be changed. Is it even a game?

OK, now lots of the above can be changed.

* While HyperRogue has been originally designed to be played on a tiling of the hyperbolic plane constructed from heptagons and hexagons, lots of other geometries, topologies, and tilings
  are implemented in the game. Want to play on the recently discovered Euclidean 'aperiodic hat' tiling? Yes, this is possible! See [the HyperRogue geometry page](https://www.roguetemple.com/z/hyper/geoms.php) for details.

* While (similar to most other hyperbolic visualizations) the game uses the Poincaré disk model by default, dozens of projections are supported. See the [Models and projections](https://www.roguetemple.com/z/hyper/models.php) page.
 Graphics are also highly configurable (classic roguelike ASCII mode? change the colors? change how various in-game objects look? and more).

* While HyperRogue started as a 2D game, you can also play it in a 3D view, similar to old first-person shooters. There are multiple ways of embedding 2D geometries in 3D non-Euclidean geometries
that can be applied for this. The world itself can also be fully 3D (or 4D if you count the extra dimension suggested by hills, pools and chasms), and that includes anisotropic geometries
such as Solv and Nil, rather than just the constant curvature ones.

* HyperRogue has started as a small, weird technical experiment, but it turned out that hyperbolic geometry combined with basic roguelike rules (time moves only when you move on a grid)
makes for exceptionally great gameplay. There are multiple gameplay modes which exhibits
different facets of it. Orb Strategy Mode focuses more on resource management, Pure Tactics Mode lets you master indiviual lands, line-of-sight and weapon modes change the
basic aspects of the game, casual mode allows you to save the game.

* On top of that, there are game modes which change the classic roguelike gameplay to something completely different. This includes:
real-time non-grid-based 'shmup' mode, real-time racing mode, and a peaceful puzzle mode. Play the "shmup mode" in first-person mode, and then the game becomes a first-person shooter!

* Last but not least, HyperRogue is great if you just want to play with tilings, topologies and geometries (and not playing a game).
Want to create a paper model of a hyperbolic plane?
Want to print out a weird Euclidean tiling? Want to create an RPG campaign taking place in a non-Euclidean world, and need a tool in which you could draw the map? Want to create a hyperbolic
picture that you could use in your math paper? Want to load Escher's Circle Limit graphics as a texture and walk on them?
Are you an amateur mathematician working on periodic tilings, and you need a tool that can visualize the tilings you create?
All of this is possible in HyperRogue, and even more in the RogueViz engine!

## RogueViz

HyperRogue uses [RogueViz](http://roguetemple.com/z/hyper/rogueviz.php), which is our engine for non-Euclidean games, computations and visualizations.
This repo includes the source code of RogueViz demos in subdirectory `rogueviz`, but
not the data, which is available on [itch.io](https://zenorogue.itch.io/rogueviz). RogueViz is funded by the National Science Centre, Poland, grant UMO-2019/35/B/ST6/04456.

## Development ##

### Build prerequisites ###

On Linux with apt-get:

```sudo apt-get install make g++ libsdl1.2-dev libsdl-ttf2.0-dev libsdl-gfx1.2-dev libsdl-mixer1.2-dev libglew-dev libpng-dev zlib1g-dev```

On macOS with Homebrew:

```brew install sdl sdl_ttf sdl_gfx sdl_mixer glew libpng```

On Windows in the MSYS2 UCRT shell:

```pacman -S mingw-w64-ucrt-x86_64-gcc mingw-w64-ucrt-x86_64-glew mingw-w64-ucrt-x86_64-SDL mingw-w64-ucrt-x86_64-SDL_mixer mingw-w64-ucrt-x86_64-SDL_ttf mingw-w64-ucrt-x86_64-SDL_gfx make```

### Building HyperRogue from source ###
```
git clone https://github.com/zenorogue/hyperrogue.git hyperrogue
cd hyperrogue
HYPERROGUE_USE_GLEW=1 HYPERROGUE_USE_PNG=1 make
```

The `mymake` program builds HyperRogue in parts. It takes longer than the method shown above, but it uses significantly less memory during compilation, and when you change something, `mymake` will only recompile the changed file.
(Note: mymake is not perfect, and will not work correctly if the internal layout of structs has been changed. So, if you pull the new version after a long time, you should probably force a clean build by doing `rm -f mymake_files` first.)
Additionally, it can be easily configured, e.g., to produce an optimized build, or to include addons (see `mymake.cpp` for some example invocations, and `devmods` for some example addons).
Most useful parameters include `-O3` (optimized build), `-sdl2` (use SDL2 instead of the default SDL1.2), `-rv` (include the RogueViz demos), `-vr` (build the VR version). Compiler flags like `-Werror` (treat warnings as errors) and `-march=native` work too.


```
make mymake && ./mymake -O3
```

The source code is not documented very well. You can see the current state of the documentation, as generated by Doxygen, [here](https://zenorogue.github.io/hyperrogue-doc/).

## Discussion ##
The best place to discuss HyperRogue is our [Discord server](https://discord.com/invite/8G44XkR).
