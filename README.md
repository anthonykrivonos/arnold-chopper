# Arnold Chopper

Arnold Chopper is a free sampler for GarageBand and Logic Pro on Mac. Drop in a record and it looks for a hook, cuts four bars into pieces, and puts each piece on a key. Speed up the project for that pitched-up soul sound, or turn on **Keep pitch** to leave the singer’s voice where it was. Bring your own audio; no songs come with the plug-in.

![A section of “Bound” by the Ponderosa Twins Plus One, with two chops playing](docs/screenshot.png)

## Install on Mac

You need macOS 12 or later and a music app that loads Audio Unit instruments, such as GarageBand or Logic Pro. The same installer works on Intel and Apple silicon. Arnold Chopper opens inside your music app; you won’t find it in Applications.

1. Quit your music app. Open [Arnold Chopper releases](https://github.com/anthonykrivonos/arnold-chopper/releases) and look under **Assets** for the `.pkg` installer. You don’t need the source code, Xcode, or Terminal.
2. Double-click the installer and follow the prompts. It installs the instrument for your Mac account.
3. Reopen your music app and add Arnold Chopper to an instrument track (see below).

**About the preview:** An installer ending in `-unsigned-preview.pkg` hasn’t been verified by Apple. If macOS blocks it, leave your security settings alone and wait for a signed, notarized release.

## Play your first chop

1. In GarageBand, create a **Software Instrument** track. Press **B** for Smart Controls, expand **Plug-ins**, and click the **Instrument** slot. Choose **AU Instruments → Anthony → Arnold Chopper**. In Logic Pro, use the Instrument slot on a software instrument channel strip. It’s an instrument, so it won’t appear in the Audio FX menu.
2. Drop an audio file onto the waveform or click **Import**. Arnold Chopper copies the song to `Music/Chipmunk Soul` and looks for a section to play. Your original stays put. Use **Load Song** to open the copy later.
3. Click a numbered key in the plug-in. Hold it to keep playing; release it to stop. A MIDI keyboard works too: by default, the first chop is MIDI note 60 (C3 in GarageBand). No controller? Press **⌘K** in GarageBand for Musical Typing and set the octave to C3.
4. Try **Next Idea** to hear another part of the song, or drag the top waveform strip to pick the section yourself.

**Can’t find the instrument in GarageBand?** Check **GarageBand → Settings → Audio/MIDI → Audio Units**, then quit and reopen GarageBand. If GarageBand takes the keystrokes while the plug-in window is open (reported in 10.4.14), use Musical Typing or a MIDI keyboard.

## Working with a sample

| To… | Use… |
| --- | --- |
| Change where the cuts fall | Choose **1, 2, 4, or 8 bars**. **Transients** cuts on hits; turn up **Sensitivity** to include quieter ones. **Beats** cuts on detected beats; **Even** spaces the cuts evenly. Drag a marker to move it, double-click to add one, or Option-click to remove it. ⌘Z undoes an edit. |
| Try a different phrase | **Best Part** looks for a recurring vocal hook. **Prev Idea** and **Next Idea** move through suggested sections. **Reset** cuts the current section again. [How the suggestions work](docs/development.md#how-the-sampler-picks-a-section) |
| Change a single chop | Click its key and adjust **Pitch**, **Volume**, or **Reverse** below it. Chops in the same **Mute group** cut each other off. Option-click a key to cycle its group. **Choke** applies that behavior across all chops. |
| Decide what a held key does | **Continue** plays past the next marker, **Stop at end** stops there, and **Loop** repeats the chop until you release the key. You can hold several keys together. |
| Match your project | **Sync to tempo** changes playback speed as your project tempo changes. A faster project raises the pitch. Turn on **Keep pitch** to stretch the audio instead, then use **Pitch** to tune it separately. |
| Roughen up the sound | **Crunch** adds SP-1200-style grit. **Vinyl** adds crackle, hiss, and pitch wobble. Use **Low Cut** and **High Cut** to filter the sample. **Swing** delays off-beat sixteenths; try 54–62%. |
| Add drums | Choose one of ten synthesized kits, including 808, 909, LinnDrum and SP-1200 styles. Click the drum pads, use **Shift+1** through **Shift+0** in the plug-in, or play the octave below the chops on a MIDI keyboard. A closed hi-hat cuts off an open one. |
| Play from the plug-in window | Click inside the window and hold **Shift**. `A S D F G H J K L ; '` play white keys; `W E T Y U O P` play black keys. **Shift+Z/X** changes octave. **Instant play** sends those keys and pads straight to the speakers. Turn it off to hear them through the track’s volume fader and effects. |

![A section of “Sparks” synced to 150 BPM with loops and the SP-1200 kit](docs/screenshot-sparks.png)

## Record or export

- **Record into GarageBand:** Arm the instrument track and play a MIDI keyboard or Musical Typing. GarageBand doesn’t record clicks or notes played directly inside the plug-in window.
- **Record inside Arnold Chopper:** Click **Record**, play the keys or drum pads, then click **Stop**. Drag the take onto your instrument track to edit it as MIDI. If you recorded while the project was playing, drop the take on the bar where you played the first note to line it up again. **Quantize** snaps notes to sixteenths on export. Clicking or dragging the take writes a MIDI file to `Music/Chipmunk Soul/MIDI`; pressing Stop alone doesn’t save a file.
- **Export audio:** Drag a numbered key out of the plug-in to export that chop as a WAV. A copy stays in `Music/Chipmunk Soul/Chops`.

## Where your files go

Arnold Chopper loads up to the first 12 minutes of a recording. To chop a section later in a long mix, trim a copy to that section before importing it.

Projects remember the song’s path, your chops, and your settings. If you move the imported copy, use **Load Song** to find it again. You can import several songs at once; the first one opens. Importing the same file again reuses the copy. If the plug-in can’t read the original folder, it may ask for permission to let Finder copy the song. You can also copy it into `Music/Chipmunk Soul` yourself.

To uninstall, quit your music app. In Finder, choose **Go → Go to Folder** and paste `~/Library/Audio/Plug-Ins/Components`. Move `ArnoldChopper.component` to the Trash. Leave `Music/Chipmunk Soul` alone to keep your songs, MIDI takes, and exported chops.

[Build from source, run tests, or package a release](docs/development.md) · [MIT license](LICENSE)
