# Kona Pod Change Log

Noted here are the high level changes for the app.  Each update
includes a short user-oriented description.  The next release is 0.1
following incremental updates through the 0.0.n series.

See the [Install
Guide](https://gjwgit.github.io/konapod/INSTALL.html) for
installation instructions on any platform.

Contributions are welcome. Visit
[github](https://github.com/gjwgit/konapod) to submit an issue or, even
better, fork the repository yourself, update the code, and submit a
Pull Request. Coding documentation is
[available](https://solidcommunity.au/docs/konapod/).

We make this project available for free so if you appreciate the app
then please show some ❤️ and tap on the star at
[GitHub](https://github.com/gjwgit/konapod) to support our work.

This app is pair programmed by [Graham
Williams](https://togaware.com/Graham.Williams.html) and [Claude
Code](https://claude.com/product/claude-code).

## 1.1 Migrate to using Copier for Templates

+ Migrate to material_ui with solidui 2.0.2 [1.1.9 20261208 gjw]

+ New log entry queries the car for current readings [1.1.8 20261120 gjw]

+ Cost per kWh or total cost calculated from the other [1.1.7 20261116 gjw]

+ Readings on one line, EV Range before Remaining [1.1.6 20261116 gjw]

+ Max charge rate and calculated average charge rate [1.1.5 20261116 gjw]

+ Busy animation on Save while the entry is saving [1.1.4 20261116 gjw]

+ Log book PDF shows coordinates and address [1.1.3 20261116 gjw]

+ Look up the address for log coordinates, show both in list [1.1.2 20261116 gjw]

+ Charge rate before energy, finish time before duration [1.1.1 20261116 gjw]

+ Move to copier [1.1.0 20261103 gjw]

## 1.0 Consolidate

+ Bump to the latest solidui and solid pod [1.0.2 20261016 gjw]
+ A log entry remembers which kWh figures were estimated [1.0.1 20260927 gjw]
+ Do not lose log entry edits on Save, Cancel or Close [1.0.0 20260927 gjw]

## 0.2 Support Saving and Loading Status/History

+ Log in from Settings, and say why a Bluelink login failed [0.2.61 20260926 gjw]
+ Revert to skia for rendering not impeller [0.2.60 20260915 gjw]
+ Split the Bluelink end readings fetch into its own file [0.2.59 20260914 gjw]
+ Estimate missing kWh readings from the battery % [0.2.58 20260914 gjw]
+ Update to solidpod 1.0.22 and solidui 1.0.41 [0.2.57 20260914 gjw]
+ Remember the window size between sessions [0.2.56 20260913 gjw]
+ Total cost auto-calculates from energy delivered [0.2.55 20260911 gjw]
+ Edit the charge finish time in the log entry editor [0.2.54 20260905 gjw]
+ Prompt to save unsaved log entry on window close [0.2.53 20260808 gjw]
+ Debug out of date python bluelink script [0.2.52 20260803 gjw]
+ Last updated for more accurate charge end time [0.2.51 20260803 gjw]
+ Review and fix snackbars and tooltips [0.2.50 20260725 gjw]
+ Note missing log title rather than silent ignore [0.2.49 20260724 gjw]
+ Update solidui/solidpod dependencies [0.2.48 20260703 gjw]
+ Improved error checking for login failure [0.2.47 20260619 gjw]
+ Remove redundant EXPORT button from app bar [0.2.46 20260612 gjw]
+ Reorder SETTINGS/BACKUP [0.2.45 20260611 gjw]
+ Add a BACKUP service [0.2.44 20260610 gjw]
+ Add a map when GPS coords are available [0.2.43 20260530 gjw]
+ Updated log layout and improve cehcks of install [0.2.42 20260525 gjw]
+ Autocalc total cost in LOG BOOK [0.2.41 20260516 gjw]
+ Improve LOG BOOK presentation [0.2.40 20260515 gjw]
+ Add km/h and $/km to the log book charge summary [0.2.39 20260511 gjw]
+ Migrate to EMACS TEXT FIELD [0.2.38 20260505 gjw]
+ Restructure battery observation file sizes [0.2.37 20260504 gjw]
+ Allow battery observation entry to be deleted [0.2.36 20260504 gjw]
+ Move efficiency plot to more logical location [0.2.35 20260503 gjw]
+ Analysis of battery km versus % and kWh [0.2.34 20260502 gjw]
+ Add export for history [0.2.33 20260423 gjw]
+ Fine tune the log book entry and PDF [0.2.32 20260422 gjw]
+ Auto update duration/cost when data from Bluelink [0.2.31 20260422 gjw]
+ Export/Import JSON and Export PDF [0.2.30 20260413 gjw]
+ Improved history listing [0.2.29 20260412 gjw]
+ Store credentials securely [0.2.28 20260412 gjw]
+ Make location selectable [0.2.27 20260412 gjw]
+ Ensure popups don't dimsiss on lose focus in app [0.2.26 20260412 gjw]
+ Add tooltips everywhere [0.2.25 20260405 gjw]
+ Additional tool tips for the STATUS hero card [0.2.24 20260405 gjw]
+ Add a HERO card to DRIVING [0.2.23 20260404 gjw]
+ Refine the table [0.2.22 20260404 gjw]
+ Add CONSUMED column for where consumed [0.2.21 20260402 gjw]
+ Add % REGEN and EFFICIENCY to DRIVING table [0.2.20 20260402 gjw]
+ Show busy animation on loading log book [0.2.19 20260402 gjw]
+ Additional log book data collection [0.2.18 20260329 gjw]
+ Add a Log Book [0.2.17 20260327 gjw]
+ Pushing VISUALS as DRIVING high in the menu [0.2.16 20260324 gjw]
+ Refactor code [0.2.15 20260319 gjw]
+ Restructure in separate pages folder [0.2.14 20260319 gjw]
+ Add stats page [0.2.13 20260319 gjw]
+ Refactor pages into class specific files [0.2.12 20260319 gjw]
+ Add registration date [0.2.11 20260319 gjw]
+ Add EV Efficiency [0.2.10 20260318 gjw]
+ Code update to use Gap() [0.2.9 20260318 gjw]
+ Fine tuning the home page [0.2.8 20260318 gjw]
+ Further cleanup [0.2.7 20260317 gjw]
+ Combined energy/regen chart [0.2.6 20260317 gjw]
+ Fine tune displayed data [0.2.5 20260317 gjw]
+ Add visualisations feature [0.2.4 20260316 gjw]
+ Write and read now working [0.2.3 20260316 gjw]
+ Add Version Widget [0.2.2 20260316 gjw]
+ Add dark/light mode [0.2.1 20260316 gjw]
+ Initial solid implementation without save [0.2.0 20260316 gjw]

## 0.1 Initial App

+ Initial working app to view data [0.1.0 20260314 gjw]
