# Gather Of Clouds

GoC is a native (swift/swiftUI) Mac OS desktop widget that hosts an instance of WKWebView and plays a YouTube playlist.  The only thing that needs to be configurable is the playlist.  the user will enter the URL to the playlist and the widget will load the playlist.  The widgets size should be no smaller than the clock widget and not more than 4 times as large (ie 2 clock widgets tall and 2 clock widgets wide),

How this is used: I have a few very long playlists of ambient music that I leave playing the background.  They help me focus on work.  Right now I have a web-browser that I place in the corner of a screen (i have 2) to keep it out of the way.  the idea is to have an app that will let me select a playlist and it just stays out of the way. I can see the visuals if I want, but it's generally just out of the way.  A fixed window, whether floating, or whatever is fine.  the goal is to make this easy and non-intrusive so I can stay focused on whatever I'm working on.
A gear icon, ellipses or whatever that pops up a dialog or something is fine.  the dialog would let me enter the URL to the playlist.  There would be a button to click which would load the playlist and start it playing.

I want to create a json config file that stores the play list urls.  The structure will look like:
[
    { "name":"playlist1", "url":"https://youtube.com/whatever"},
    { "name":"playlist1", "url":"https://youtube.com/whatever"},
    { "name":"playlist1", "url":"https://youtube.com/whatever"}
]
When the user clicks the settings icon a dialog with a dropdown list will be displayed.  the list will show the name of the play list.  when the user clicks the item in the list the url will be used to load the webview with the playlist.  The config file with the playlists should be packaged as a part of the application.

Ambient - snow
https://youtube.com/playlist?list=PLaCSMINYf1JpYM0ti0HHc9QWI7kM9t1Zn&si=OPx2HyxNBL-qMCjI

work music - ambient
https://youtube.com/playlist?list=PLaCSMINYf1JqsOvyyvWK0hko3OBaBIJWk&si=BSG9wdR-02SKkJdf

work music - music
https://youtube.com/playlist?list=PLaCSMINYf1Jr1It7jtaK8ZQSP9s6Zzp-N&si=61SCpL-AnQB7J0GQ