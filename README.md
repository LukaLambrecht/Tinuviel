# Tinuviel

A minimalistic music player and YouTube wrapper.

### Introduction
Tinuviel is a very minimalistic music player that wraps around YouTube.
It keeps YouTube's nice features (huge library, automatic playlists, etc.),
while skipping the ads and other annoying / superfluous bits.
To achieve this, Tinuviel uses the [yt-dlp](https://pypi.org/project/yt-dlp/) package.

Tinuviel comes both with a command line interface for hardcore users,
and a graphical interface in the web browser for regular people.
The web interface allows multiple devices to connect to the same player instance,
simply by flashing a QR code, so the queue can be modified by different users
as long as they are connected to the same local network.

### Installation
Clone this repository in a location of your choice as follows:
```
git clone https://github.com/LukaLambrecht/Tinuviel.git
```

Install the required packages in a python virtual environment as follows:
```
./install.sh
```
You can rerun this to update those packages as well.
In particular, this might be needed once in a while for the `yt-dlp` package,
to keep up to date with YouTube's internal changes.

### How to run
For the most basic case, run as follows:
```
./tinuviel.sh
```
Do `./tinuviel.sh -h` to see a list of all options.
In particular, you can choose between the command line and graphical web interfaces.

### Command line interface
Start Tinuviel in the command line interface mode as follows:
```
./tinuviel.sh
```
(or add `--mode cli` to be explicit).

On startup, you should see something like this:

<img src="docs/screenshots/cli_start.png" width="1000"/>

Type in some words to search for something to play, for example:

<img src="docs/screenshots/cli_search.png" width="1000"/>

Enter the number of the desired option to start the audio. It looks like this:

<img src="docs/screenshots/cli_playing.png" width="1000"/>

You can pause, skip to the next or previous song, or do a new search using the commands shown on startup.
Use `view` to show the queue (which is retrieved from YouTube's radio).

### Web interface
Start Tinuviel in graphical (web) interface mode as follows:
```
./tinuviel.sh --mode web
```
By default, only the device that runs Tinuviel can connect to its server.
If you want the option to connect other devices, add the `--host all` option.
Note: this implies all users on your local network can connect to this Tinuviel instance.

On startup, you should see a page like this:

<img src="docs/screenshots/web_start.png" width="800"/>

Use the search bar in the upper right hand corner to search for something to play, for example:

<img src="docs/screenshots/web_search.png" width="800"/>

Click the desired option to start the audio. It looks like this:

<img src="docs/screenshots/web_playing.png" width="800"/>

The list on the right hand side shows the queue (which is retrieved from YouTube's radio).
You can pause, skip to the next or previous song, or do a new search.

Click the button in the upper right hand corner to show a QR code;
you can scan this QR code with your phone to connect to the same web server and control Tinuviel from there.
For devices without a camera, you can enter the shown address manually in the address bar in you web browser.

### Desktop icon
As an alternative to typing `./tinuviel.sh <options>`, you can install a simple clickable Tinuviel icon,
which will appear on the desktop and in the application menu.
To install this icon, run the following command:
```
./install-launcher.sh
```

Clicking the icon does the same as `./tinuviel.sh --mode web --host all`:
it opens a terminal window (showing the address and QR code) and the web page.
Close the terminal window to stop Tinuviel.
Only one instance of the web interface runs at a time:
clicking the icon again (or running `./tinuviel.sh --mode web` again) while Tinuviel is running
simply reopens the existing page in the browser.
Use `./install-launcher.sh --remove` to remove the icon again,
and rerun `./install-launcher.sh` in case you moved the Tinuviel directory.

### Guidelines for remote access
Tinuviel was originally meant to run in minimalistic environments,
in particular a Raspberry Pi with a tiny touchscreen attached.

For setting up Tinuviel (`./install.sh`, `./install-launcher.sh`),
updating it (e.g. with `git pull`), the easiest way is via wireless ssh access
over a local network from a computer.

Once set up, no connection is needed and everything can be run with simple taps
on the Pi's touchscreen.
