# Cooldown Craft Companion

An addon for World of Warcraft that tracks your profession craft cooldowns across all your characters and lets you easily export reminders to your calendar.

## Features

- **Automatic Cooldown Tracking**: Automatically detects when you craft items with long cooldowns (like Mooncloth, Arcanite Bars, Legionite Bars, or Salt Shaker).
- **Account-Wide Login Alerts**: Alerts you when you log into any character if you have crafts ready across any of your characters.
- **In-Game Notifications**: Notifies you the moment a craft finishes while you are playing.
- **Calendar Reminders**: Export one-click Google Calendar links or downloadable `.ics` calendar files to set reminders on your phone, PC, or email.
- **In-Game Window**: Clean UI showing all active cooldowns, time remaining, and completion dates.
- **Custom Cooldowns**: Add and track custom recipes and items with simple chat commands.

## Installation

1. Copy the `CooldownCraftCompanion` folder into your World of Warcraft `Interface/AddOns` directory.
2. Ensure the folder is named `CooldownCraftCompanion`.
3. Enable **Cooldown Craft Companion** on your character-select AddOns screen.

## How to Use

### In-Game Window
Open the cooldown tracker at any time by typing:
```text
/cc
```
or
```text
/cc show
```
or
```text
/cc toggle
```

You can bind a key to toggle the window in World of Warcraft's **Key Bindings** menu (under the **Cooldown Craft Companion** category).

The window lists your active cooldowns, shows how much time is remaining, and gives you buttons to export calendar reminders or reset timers.

### Chat Commands

| Command                              | Description                                                 |
|:-------------------------------------|:------------------------------------------------------------|
| `/cc` or `/cc show`                  | Open the main cooldown tracker window                       |
| `/cc toggle`                         | Toggle open/close the main cooldown tracker window          |
| `/cc ready`                          | Print all active cooldowns and ready times to chat          |
| `/cc google [item]`                  | Generate a Google Calendar link for a craft                 |
| `/cc ics [item]`                     | Generate an iCalendar (`.ics`) export for your calendar app |
| `/cc add <itemID> <hours> [spellID]` | Track a custom craft cooldown                               |
| `/cc remove <itemID>`                | Stop tracking a custom item                                 |
| `/cc reset <itemID>`                 | Clear the active cooldown for an item                       |
| `/cc reset all`                      | Clear all active cooldowns on the current character         |
| `/cc mark <itemID>`                  | Manually start a cooldown timer for an item                 |

### Exporting to Your Calendar

- **Google Calendar**: Type `/cc google` or click **Google** in the addon window. Copy the link into your web browser to add the reminder directly to your Google Calendar.
- **Apple / Outlook / Other Calendars**: Type `/cc ics` or click **ICS** in the addon window. Copy the text into a `.ics` file or import it into your calendar application.

## Built-In Cooldowns

The addon comes pre-configured with common profession cooldowns:

| Craft                           | Profession     |   Cooldown |
|:--------------------------------|:---------------|-----------:|
| **Gold Bar**                    | Alchemy        |     1 hour |
| **Truesilver Bar**              | Alchemy        |     1 hour |
| **Refined Scale of Onyxia**     | Alchemy        |    2 hours |
| **Arcanite Bar**                | Alchemy        |   47 hours |
| **Legionite Bar**               | Alchemy        |   47 hours |
| **Transmute: Air to Fire**      | Alchemy        |   23 hours |
| **Transmute: Fire to Earth**    | Alchemy        |   23 hours |
| **Transmute: Earth to Water**   | Alchemy        |   23 hours |
| **Transmute: Water to Air**     | Alchemy        |   23 hours |
| **Transmute: Undeath to Water** | Alchemy        |   23 hours |
| **Transmute: Water to Undeath** | Alchemy        |   23 hours |
| **Transmute: Life to Earth**    | Alchemy        |   23 hours |
| **Transmute: Earth to Life**    | Alchemy        |   23 hours |
| **Refined Deeprock Salt**       | Leatherworking |   71 hours |
| **Mooncloth**                   | Tailoring      |   95 hours |
| **Dedicated Study**             | Legacy         |   23 hours |

*Note: Arcanite Bar, Legionite Bar, and Essence Transmutes share the Alchemy transmute cooldown, so crafting any of them will track the shared timer.*
