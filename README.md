# 2026-godot-flowtime-timer
This was an archived personal project from my Desktop folder, originally created in June 2026. There are screenshots from File Explorer that will be added to a folder named "archive-time-notes" within this repository, which show what the project folder looked like in December 2026, when it was uploaded here.

The app is based on an alternative to Pomodoro I had heard of online, which can be called "flowtime", "flowmodoro", etc. depending on who you ask. It uses a stopwatch to track time spent on a task and automatically calculates a break time, and from there you can start a timer that will play a sound when the break ends, as usual. Having the app handle time calculations also allows for a more complicated break time formula, which is provided below in "The Flowtime Formula" section.
- I decided that it would be better to not play a sound for tasks that are better to conclude naturally instead of being interrupted midway through flow state by an alarm, but I allowed it for break time because many of them are relatively easy to pick up where you left off (but admittedly not always).

# Running/Building the App

You will need Godot downloaded to either run it directly from the editor or build the app. Given GitHub file size constraints, I cannot upload the binaries, at least not through my current method of uploading my projects through the browser. You can either run the project directly through the Godot engine or use it to build the apps.

You can get ready to build an app on Windows by downloading the required files from https://godotengine.org/download/windows/. These are Godot itself, which should have a prominent button on that webpage, and the Export templates, which can be found in the "All downloads" section.
-  Building an Android app needs extra installs, namely the JDK and Android SDK, which are covered in the instructions from https://docs.godotengine.org/en/stable/tutorials/export/exporting_for_android.html and need to be pointed to within Godot's project settings.

# How to Use

This is the general loop:
1. Press Play to start the Work timer. (leftmost button, one right-facing triangle)
2. Press Stop to stop the Work timer. (middle button, has a square)
3. Press Play to start the Break timer. (leftmost button, one right-facing triangle)
4. When the Break timer ends, you will hear a sound.

There are extra buttons in Work mode:
- Pause: You can pause a Work or Break timer if desired. It is positioned in the same position as the Play button when the timer is active. (leftmost button, two vertical bars)
- Reset: You can reset a Work timer to zero early if desired. (rightmost button, a circular arrow)

There is also an extra button in Break mode:
- Skip: You can skip the break and go directly to Work mode without the alarm sound, if desired. (rightmost button, two right-facing triangles and a vertical bar)

# The Flowtime Formula

There were 3 different pomodoro schemes taken into account for this formula:
- (not on task) 0 minutes on task: 0-minute break
- (standard Pomodoro) 25 minutes on task: 5-minute break
- (DeskTime, 2014) 52 minutes on task: 17-minute break

The following formula works for all of the above, and can be used to find intermediate cases and extrapolate further.

$\frac{11}{2340}x^{2}+\frac{193}{2340}x = b$, where $x$ is work time and $b$ is break time. Both are measured in minutes.

# Other Notes

I had forgotten a few things since I had last looked at the 2026-godot-2-card-trainer porting project, so some amount of Microsoft Copilot was used to look up how to do certain things and figuring out which built-in objects to use. I participated in various design decisions made when arranging things within the Godot editor, and there was also some Microsoft Copilot use when coming up with the formula by providing the 3 points, asking for a formula to try out, and verifying it in Desmos.

There are also various features that are missing:
- Typing in the time spent on task rather than relying on the stopwatch (while it may open up some room for cheating the system, it can be more convenient than having to remember to press the stopwatch button before starting the task)
- Changing the alarm tone. Since it was a personal project I just put my own hardcoded alarm tone and left it there.

# About the images and alarm file

The images were created in LibreOffice Impress and pasted into Microsoft Paint. Before uploading the project to this repository, I decided to make higher-resolution images. I also created the program icon in Inkscape.

I made the alarm tone in REAPER using white noise along with some delay effects and Reaverbate, and possibly the Paranoia Mangler JS plugin as well.
