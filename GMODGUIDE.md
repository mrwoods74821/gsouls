### Render Functions - Camera and Viewport

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Functions related to camera setup, viewports, and rendering targets.

```APIDOC
## Render Functions - Camera and Viewport

### Description
Manages camera and viewport settings, including pushing and popping render targets, setting scissor rectangles, and retrieving view setup information. It also includes functions for rendering the view itself.

### Methods
- GetViewSetup
- PushRenderTarget
- PushRenderTargetEx
- PopRenderTarget
- RenderView
- SetRenderTarget
- SetRenderTargetEx
- SetScissorRect
```

--------------------------------

### Setup and Update DProperty_Generic

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A552474

Functions for DProperty_Generic, a versatile property editor. Includes setup, value change handling, and getting/setting associated rows.

```Lua
local propGeneric = DProperty_Generic( parent )

-- Setup the generic property
propGeneric:Setup( "Generic Value", "Initial Text" )

-- Handle value changes
propGeneric.ValueChanged = function( self, value ) print( "Value changed to: " .. tostring(value) ) end
```

--------------------------------

### Garry's Mod Lua: Setting Visual Studio Up for Making Binary Modules

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A561175

Guides users on configuring Visual Studio for developing binary modules for Garry's Mod. This includes setting up include paths, libraries, and build configurations.

```C++
// Visual Studio Project Properties:
// C/C++ -> General -> Additional Include Directories: Add paths to Garry's Mod SDK headers.
// Linker -> General -> Additional Library Directories: Add paths to Garry's Mod libraries.
// Linker -> Input -> Additional Dependencies: Add necessary .lib files (e.g., gmod.lib).
// Configuration Properties -> C/C++ -> Precompiled Headers: Set to "Not Using Precompiled Headers" if needed.
```

--------------------------------

### Basic UI Element Setup Examples

Source: https://wiki.facepunch.com/gmod/Using_your_Physgun~history

Provides foundational examples for creating and manipulating basic UI elements like panels, materials, and checkboxes. This demonstrates the initial setup and common property adjustments for these components.

```Lua
-- Basic UI Element Setup
-- Creating a panel
local myPanel = vgui.Create('DPanel')
myPanel:SetSize(200, 100)
myPanel:SetPos(50, 50)

-- Setting material properties
local myMaterial = Material('path/to/my_texture.vmt')
myMaterial:SetAlpha(0.8)

-- Image Checkbox example
local myCheckBox = vgui.Create('ImageCheckBox')
myCheckBox:SetPos(10, 10)
myCheckBox:SetChecked(false)

```

--------------------------------

### GMod Data Structures: Rendering and Camera

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519490

Data structures for camera information, render targets, and view setups.

```lua
CamData
CREATERENDERTARGETFLAGS
RenderCamData
RenderCaptureData
ViewData
ViewSetup
```

--------------------------------

### Garry's Mod Lua - Quick Start

Source: https://wiki.facepunch.com/gmod/NPC%3ACapabilitiesAdd~history

A quick start guide for new players or developers getting into Garry's Mod.

```markdown
Quick Start
```

--------------------------------

### Lua: Game Mechanics - Quick Start

Source: https://wiki.facepunch.com/gmod/PLAYER%3APreDrawViewModel~history

A beginner's guide to get started quickly with Garry's Mod.

```lua
-- Quick Start
-- Essential steps for new players to begin playing.
```

--------------------------------

### GMod Data Structures: Rendering and Camera

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A528523

Data structures for camera information, render targets, and view setups.

```lua
CamData
CREATERENDERTARGETFLAGS
RenderCamData
RenderCaptureData
ViewData
ViewSetup
```

--------------------------------

### Game Content and Workshop Integration

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

This covers downloading and hosting game content, mounting assets, and the rules and processes for creating and updating addons on the Steam Workshop.

```lua
-- Downloading and Hosting a Dedicated Server
-- Setting up and managing dedicated servers for Garry's Mod.

-- Mounting Content
-- How the game loads and accesses custom game assets.

-- Workshop for Dedicated Servers
-- Integrating Steam Workshop addons with dedicated servers.

-- Steam Workshop Rules
-- Guidelines and policies for Workshop content.

-- Workshop Addon Creation
-- Steps involved in creating addons for the Steam Workshop.

-- Workshop Addon Updating
-- Procedures for updating existing Workshop addons.
```

--------------------------------

### Garry's Mod Quick Start and Physics Gun

Source: https://wiki.facepunch.com/gmod/Panel%3ASetPaintBackgroundEnabled~edit

Guides for new users to quickly get started with Garry's Mod, including a specific guide on using the Physics Gun.

```lua
-- Quick Start
-- How To - Physics Gun (Physgun)
```

--------------------------------

### GMod Categories: Configuration and System

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519490

Categorized lists for system-level configurations, including file paths, global states, and DSP presets.

```lua
File Search Paths
Global States
DSP Presets
Grades
```

--------------------------------

### JIT API

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Provides Just-In-Time compilation utilities, including optimization options and runtime information.

```APIDOC
## opt.start

### Description
Starts Just-In-Time compilation optimization.

### Method
N/A

### Endpoint
N/A

## util.funcbc

### Description
Gets the byte code of a function.

### Method
N/A

### Endpoint
N/A

## util.funcinfo

### Description
Gets information about a function.

### Method
N/A

### Endpoint
N/A

## util.funck

### Description
Gets the key of a function.

### Method
N/A

### Endpoint
N/A

## util.funcuvname

### Description
Gets the name of a function's upvalue.

### Method
N/A

### Endpoint
N/A

## util.ircalladdr

### Description
Gets the address of an IR call.

### Method
N/A

### Endpoint
N/A

## util.traceexitstub

### Description
Traces the exit stub of a function.

### Method
N/A

### Endpoint
N/A

## util.traceinfo

### Description
Traces information about a function.

### Method
N/A

### Endpoint
N/A

## util.traceir

### Description
Traces the IR of a function.

### Method
N/A

### Endpoint
N/A

## util.tracek

### Description
Traces the key of a function.

### Method
N/A

### Endpoint
N/A

## util.tracemc

### Description
Traces the MC of a function.

### Method
N/A

### Endpoint
N/A

## util.tracesnap

### Description
Traces a snapshot of a function.

### Method
N/A

### Endpoint
N/A

## arch

### Description
Gets the JIT architecture.

### Method
N/A

### Endpoint
N/A

## os

### Description
Gets the JIT operating system.

### Method
N/A

### Endpoint
N/A

## version

### Description
Gets the JIT version.

### Method
N/A

### Endpoint
N/A

## version_num

### Description
Gets the JIT version number.

### Method
N/A

### Endpoint
N/A

## attach

### Description
Attaches to the JIT.

### Method
N/A

### Endpoint
N/A

## flush

### Description
Flushes the JIT cache.

### Method
N/A

### Endpoint
N/A

## off

### Description
Turns off the JIT.

### Method
N/A

### Endpoint
N/A

## on

### Description
Turns on the JIT.

### Method
N/A

### Endpoint
N/A

## status

### Description
Gets the JIT status.

### Method
N/A

### Endpoint
N/A
```

--------------------------------

### GWEN Module

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

Functions related to the GWEN GUI library.

```APIDOC
## GWEN Module

### Description
Functions related to the GWEN GUI library.

### Endpoints
- `GWEN.CreateTextureBorder(tex, w, h)`
- `GWEN.CreateTextureCentered(tex, w, h)`
- `GWEN.CreateTextureNormal(tex, w, h)`
- `GWEN.TextureColor(tex, color)`
```

--------------------------------

### Lua Basics: Getting Started with LuaLS

Source: https://wiki.facepunch.com/gmod/Tool%3ABuildConVarList~edit

This section covers the fundamental aspects of getting started with Lua in Garry's Mod, including the use of LuaLS for enhanced development. It likely details environment setup and basic scripting practices.

```lua
--- Basics - Getting Started
-- This section covers the fundamental aspects of getting started with Lua in Garry's Mod, including the use of LuaLS for enhanced development.

-- Example of a basic Lua script:
print('Hello, Garry\'s Mod!')

-- Example using LuaLS features (hypothetical):
local player = Player()
player:Nick('NewName')

-- For more advanced topics, refer to specific documentation sections.
```

--------------------------------

### GMod Categories: Configuration and System

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517161

Categorized lists for system-level configurations, including file paths, global states, and DSP presets.

```lua
File Search Paths
Global States
DSP Presets
Grades
```

--------------------------------

### JIT Module

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

Functions for Just-In-Time compilation and related utilities.

```APIDOC
## JIT Module

### Description
Functions for Just-In-Time compilation and related utilities.

### Endpoints
- `jit.opt.start()`
- `jit.util.funcbc(func)`
- `jit.util.funcinfo(func)`
- `jit.util.funck(func)`
- `jit.util.funcuvname(func)`
- `jit.util.ircalladdr(ir)`
- `jit.util.traceexitstub(trace)`
- `jit.util.traceinfo(trace)`
- `jit.util.traceir(trace)`
- `jit.util.tracek(trace)`
- `jit.util.tracemc(trace)`
- `jit.util.tracesnap(trace)`
- `jit.arch`
- `jit.os`
- `jit.version`
- `jit.version_num`
- `jit.attach(pid)`
- `jit.flush()`
- `jit.off()`
- `jit.on()`
- `jit.status()`
```

--------------------------------

### Package Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517162

Functions for checking loaded packages and viewing all available packages.

```APIDOC
## Package Management

### Description
Functions to manage and inspect loaded packages, including checking if a package is loaded and viewing all available packages.

### Functions
- `package.loaded()`
- `package.seeall()`
```

--------------------------------

### IconEditor Icon Rendering and Setup

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Functions for rendering and setting up icons in an IconEditor, including layout options, refreshing, and updating from entities.

```Lua
AboveLayout
BestGuessLayout
FillAnimations
FullFrontalLayout
OriginLayout
Refresh
RenderIcon
RightLayout
SetDefaultLighting
SetFromEntity
SetIcon
UpdateEntity
```

--------------------------------

### Presets API

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A526509

Functions for managing preset configurations.

```APIDOC
## Presets API

### Description
Functions for managing and manipulating presets.

### Endpoints
- `presets.Add(name, table)`: Adds a new preset.
- `presets.BadNameAlert()`: Displays an alert for an invalid preset name.
- `presets.Exists(name)`: Checks if a preset with the given name exists.
- `presets.GetTable(name)`: Retrieves the data for a specific preset.
- `presets.OverwritePresetPrompt(name)`: Prompts the user to overwrite an existing preset.
- `presets.Remove(name)`: Removes a preset.
- `presets.Rename(oldName, newName)`: Renames a preset.

```

--------------------------------

### Garry's Mod Lua Essentials

Source: https://wiki.facepunch.com/gmod/Panel%3AGetSkin~edit

Basic guides covering getting started with Lua, LuaLS, and essential programming concepts.

```lua
-- Basics - Getting Started
-- Basics - LuaLS
-- Bitwise Guide
-- Cheat Sheet
```

--------------------------------

### Garry's Mod LuaLS and Basics

Source: https://wiki.facepunch.com/gmod/Entity%3AGetRight~history

Guides on getting started with LuaLS for code completion and understanding basic Lua syntax.

```lua
Basics - Getting Started
Basics - LuaLS
```

--------------------------------

### DFileBrowser Methods: SetupFiles, ShowFolder, SortFiles

Source: https://wiki.facepunch.com/gmod/Player%3AStartSprinting~edit

These methods are used within DFileBrowser to manage the displayed files. SetupFiles populates the browser with files from the current directory. ShowFolder navigates to a specific folder, and SortFiles arranges the files based on a sorting criteria.

```Lua
-- Example usage (hypothetical):
local fileBrowser = vgui.Create('DFileBrowser', parent)
fileBrowser:SetPath('./')
fileBrowser:SetupFiles()
-- To show a subfolder:
-- fileBrowser:ShowFolder('MyFolder')
fileBrowser:SortFiles(1) -- Sort by name, for example
```

--------------------------------

### GMod Entity:NetworkVar Setup Example

Source: https://wiki.facepunch.com/gmod/Entity%3ANetworkVar~edit

Demonstrates how to set up network variables for an entity using the NetworkVar function. It shows setting Float, Vector, and omitting the slot argument. It also includes examples of setting and getting these network variables.

```lua
function ENT:SetupDataTables()
    self:NetworkVar( "Float", 0, "Amount" )
    self:NetworkVar( "Vector", "StartPos" ) -- note arguments shift if slot is omitted
    self:NetworkVar( "Vector", "EndPos" )
end

-- Setting values on the entity
self:SetStartPos( Vector( 1, 0, 0 ) )
self:SetAmount( 100 )

-- Getting values
local startpos = self:GetStartPos()
```

--------------------------------

### Garry's Mod: Properties File Localization Example (Properties)

Source: https://wiki.facepunch.com/gmod/Addon_Localization~diff%3A548166

Example of a Garry's Mod localization .properties file, demonstrating key-value pairs for translations. Lines starting with '#' are comments. Keys must not contain spaces.

```properties
# This is a comment
spawnmenu.content_tab=Spawnlists
spawnmenu.category.npcs=NPCs
spawnmenu.category.addons=Addons
```

--------------------------------

### Server Administration and Configuration

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

This covers aspects of managing Garry's Mod dedicated servers, including command-line parameters, server operator rules, and steam game server accounts.

```lua
-- Command Line Parameters
-- Launching and configuring the dedicated server using command-line arguments.

-- Linux Dedicated Server Hosting
-- Specific instructions for hosting servers on Linux systems.

-- Server Operator Rules
-- Guidelines for server administrators.

-- Steam Game Server Accounts
-- Information on obtaining and using Steam Game Server Accounts.
```

--------------------------------

### Garry's Mod - Version Control and Updates

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

This covers topics related to game updates, developer branches, and changelogs.

```lua
-- Dev Branch
-- Information about the development branch of Garry's Mod.

-- Update Preview Changelog
-- Details on upcoming game updates.
```

--------------------------------

### Shared Lua Code Execution Example

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A528523

This example illustrates how to structure Lua code in Garry's Mod to run on shared, client, and server environments. It shows a basic print statement for shared execution, followed by conditional prints for server and client execution.

```lua
print( "Hello Shared!" )

if SERVER then
print( "Hello Server!" )
end

if CLIENT then
print( "Hello Client!" )
end
```

--------------------------------

### jit.opt.start

Source: https://wiki.facepunch.com/gmod/render

Starts JIT optimization.

```APIDOC

```

--------------------------------

### Configure DProperty_VectorColor

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A552474

Functions for DProperty_VectorColor, used for editing color values represented as vectors. Includes setup and setting the color value.

```Lua
local propColor = DProperty_VectorColor( parent )

-- Setup the color property
propColor:Setup( "Color Property" )

-- Set the color value (e.g., using a Color object or a table)
propColor:SetValue( Color( 255, 100, 50 ) )
```

--------------------------------

### Garry's Mod Modding and Tools

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

This section provides guides on using various tools and techniques for modding Garry's Mod, including the physics gun, spawning props, and utilizing the context menu.

```lua
-- How To - Physics Gun (Physgun)
-- Detailed explanation of the Physics Gun's functionality and usage.

-- Spawning Props
-- Methods for spawning and manipulating props in the game world.

-- The Context Menu
-- Information on the context menu and its interaction with entities and tools.
```

--------------------------------

### GMod Lua Entity: OnEntityCopyTableFinish

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519492

Called after an entity's data has been copied using a table. This can be used for post-copy setup.

```lua
ENTITY:OnEntityCopyTableFinish( )
```

--------------------------------

### Garry's Mod Lua: Creating Binary Modules: Premake

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A561175

Details the process of creating binary modules for Garry's Mod using Premake. Premake is a build configuration tool that simplifies cross-platform builds.

```Lua
workspace "MyGmodModule"

    configurations { "Debug", "Release" }

    project "my_module"
        kind "SharedLib"
        language "C++"
        cppdialect "C++17"

        files { "src/**" }

        includedirs { "include" }

        filter "configurations:Debug"
            symbols "On"

        filter "configurations:Release"
            optimize "On"

        filter { "system:windows" }
            defines { "_CRT_SECURE_NO_WARNINGS" }
```

--------------------------------

### GMod Categories: Configuration and System

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A528523

Categorized lists for system-level configurations, including file paths, global states, and DSP presets.

```lua
File Search Paths
Global States
DSP Presets
Grades
```

--------------------------------

### Derma GUI Development in Garry's Mod

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

This covers the Derma framework for creating graphical user interfaces in Garry's Mod, including basic guides, panel customization, skin creation, and advanced VGUI elements.

```lua
-- Derma Basic Guide
-- Introduction to the Derma framework for creating UI elements.

-- Introduction To Using Derma
-- Covers the core components and usage patterns of Derma.

-- Derma Skin Creation
-- How to create custom visual styles for Derma panels.

-- Panel Customization
-- Modifying the appearance and behavior of individual Derma panels.

-- VGUI Creating Custom Elements
-- Creating unique UI components beyond standard Derma elements.
```

--------------------------------

### GWEN UI Utility and Control Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A526509

Miscellaneous utility functions for GWEN, including loading controls, executing code, managing focus, and interacting with the browser.

```Lua
Exec()
Find()
GetClassName()
GetHTMLMaterial()
GetDockMargin()
GetDockPadding()
GetFont()
GetHTMLMaterial()
GetSkin()
GetTable()
GetTooltip()
GetTooltipDelay()
GetTooltipPanel()
GetValidReceiverSlot()
GetValue()
GoBack()
GoForward()
GoToHistoryOffset()
GotoTextEnd()
GotoTextStart()
GWEN_SetCheckboxText()
GWEN_SetControlName()
GWEN_SetDock()
GWEN_SetHorizontalAlign()
GWEN_SetMargin()
GWEN_SetMax()
GWEN_SetMin()
GWEN_SetPosition()
GWEN_SetSize()
GWEN_SetText()
Hide()
InvalidateLayout()
IsLoading()
IsMarkedForDeletion()
IsPopup()
IsSelectable()
IsSelected()
IsWorldClicker()
LerpPositions()
LoadControlsFromFile()
LoadControlsFromString()
LoadGWENFile()
LoadGWENString()
LoadTGAImage()
LocalCursorPos()
LocalToScreen()
MoveToAfter()
NewAnimation()
NewObject()
NewObjectCallback()
OpenURL()
ParentToHUD()
Paste()
PositionLabel()
Prepare()
Queue()
RebuildSpawnIcon()
RebuildSpawnIconEx()
Refresh()
Remove()
ResetAllFades()
RunJavascript()
SaveUndoState()
ScreenToLocal()
SelectAll()
SelectAllOnFocus()
SelectAllText()
SelectNone()
SetAllowNonAsciiCharacters()
SetAnimationEnabled()
SetDrawOnTop()
SetFocusTopLevel()
SetHeight()
SetKeyBoardInputEnabled()
SetMinimumSize()
SetOpenLinksExternally()
SetPlayer()
SetRenderInScreenshots()
SetSelectable()
SetSelected()
SetSpawnIcon()
SetSteamID()
SetTabPosition()
SetTerm()
SetTextInset()
SetTextSelectionColors()
SetToFullHeight()
SetTooltip()
SetTooltipDelay()
SetTooltipPanel()
SetTooltipPanelOverride()
SetUnderlineFont()
SetURL()
SetVerticalScrollbarEnabled()
SetWide()
SetWidth()
SetWorldClicker()
SetX()
SetY()
SetZPos()
SizeTo()
SlideDown()
SlideUp()
Stop()
StopLoading()
ToggleSelection()
Undo()
UnselectAll()
```

--------------------------------

### IconEditor Icon Rendering and Setup

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519166

Functions for rendering and setting up icons in an IconEditor, including layout options, refreshing, and updating from entities.

```Lua
AboveLayout
BestGuessLayout
FillAnimations
FullFrontalLayout
OriginLayout
Refresh
RenderIcon
RightLayout
SetDefaultLighting
SetFromEntity
SetIcon
UpdateEntity
```

--------------------------------

### GMod Categories: Configuration and System

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Categorized lists for system-level configurations, including file paths, global states, and DSP presets.

```lua
File Search Paths
Global States
DSP Presets
Grades
```

--------------------------------

### IconEditor Icon Rendering and Setup

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519166

Functions for rendering and setting up icons in an IconEditor, including layout options, refreshing, and updating from entities.

```Lua
AboveLayout
BestGuessLayout
FillAnimations
FullFrontalLayout
OriginLayout
Refresh
RenderIcon
RightLayout
SetDefaultLighting
SetFromEntity
SetIcon
UpdateEntity
```

--------------------------------

### GMod Documentation Categories

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A526509

A categorized list of documentation topics for GMod, covering various aspects of the game's development and functionality.

```lua
2D Rendering Functions
2D Rendering Hooks
3D Rendering Functions
3D Rendering Hooks
Base HUD Element List
Blocked ConCommands
Common Sounds
Common Weapon Models
CS:S Kill Icons
Cursors
Default Ammo Types
Default Effects
Default Fonts
Default Lists
Default Palette
DSP Presets
Entity Callbacks
File Search Paths
Flag Icon List
Global States
Gradients
Half-Life 2 Sounds List
Hint Class List
Lua Hooks Order
Material Flags
Post-Processing Materials
Render Hook Order
Shaders
Silkicons
VGUI and Derma Elements List
```

--------------------------------

### Start Function

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Function to initiate a process or operation.

```APIDOC
## Start Function

### Description
Initiates a process or operation. The exact functionality depends on the context in which it's called.

### Method
- Start
```

--------------------------------

### IconEditor Icon Rendering and Setup

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

Functions for rendering and setting up icons in an IconEditor, including layout options, refreshing, and updating from entities.

```Lua
AboveLayout
BestGuessLayout
FillAnimations
FullFrontalLayout
OriginLayout
Refresh
RenderIcon
RightLayout
SetDefaultLighting
SetFromEntity
SetIcon
UpdateEntity
```

--------------------------------

### Presets Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Functions for managing presets.

```APIDOC
## Presets Functions

### Description
Manages presets, allowing for adding, removing, renaming, and checking for the existence of presets. It also provides a function to retrieve preset data and handle bad names.

### Methods
- Add
- BadNameAlert
- Exists
- GetTable
- OverwritePresetPrompt
- Remove
- Rename
```

--------------------------------

### Lua: Introduction To Using Derma

Source: https://wiki.facepunch.com/gmod/NPC%3AUseAssaultBehavior~history

A guide to getting started with the Derma UI library in Garry's Mod, covering fundamental concepts and element creation.

```lua
-- Creating a button
local MyButton = vgui.Create( "DButton" )
MyButton:SetSize( 150, 40 )
MyButton:SetPos( 50, 100 )
MyButton:SetText( "Click Me" )
MyButton.DoClick = function( self )
  print( "Button clicked!" )
end
```

--------------------------------

### IconEditor Icon Rendering and Setup

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

Functions for rendering and setting up icons in an IconEditor, including layout options, refreshing, and updating from entities.

```Lua
AboveLayout
BestGuessLayout
FillAnimations
FullFrontalLayout
OriginLayout
Refresh
RenderIcon
RightLayout
SetDefaultLighting
SetFromEntity
SetIcon
UpdateEntity
```

--------------------------------

### GMod Documentation Categories

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A526509

A categorized list of documentation topics for GMod, covering various aspects of the game's development and functionality.

```lua
2D Rendering Functions
2D Rendering Hooks
3D Rendering Functions
3D Rendering Hooks
Base HUD Element List
Blocked ConCommands
Common Sounds
Common Weapon Models
CS:S Kill Icons
Cursors
Default Ammo Types
Default Effects
Default Fonts
Default Lists
Default Palette
DSP Presets
Entity Callbacks
File Search Paths
Flag Icon List
Global States
Gradients
Half-Life 2 Sounds List
Hint Class List
Lua Hooks Order
Material Flags
Post-Processing Materials
Render Hook Order
Shaders
Silkicons
VGUI and Derma Elements List
```

--------------------------------

### IconEditor Icon Rendering and Setup

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517283

Functions for rendering and setting up icons in an IconEditor, including layout options, refreshing, and updating from entities.

```Lua
AboveLayout
BestGuessLayout
FillAnimations
FullFrontalLayout
OriginLayout
Refresh
RenderIcon
RightLayout
SetDefaultLighting
SetFromEntity
SetIcon
UpdateEntity
```

--------------------------------

### IconEditor Icon Rendering and Setup

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A528523

Functions for rendering and setting up icons in an IconEditor, including layout options, refreshing, and updating from entities.

```Lua
AboveLayout
BestGuessLayout
FillAnimations
FullFrontalLayout
OriginLayout
Refresh
RenderIcon
RightLayout
SetDefaultLighting
SetFromEntity
SetIcon
UpdateEntity
```

--------------------------------

### Garry's Mod Lua: C++ Binary Module Creation (Premake)

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A513972

This snippet demonstrates how to set up a C++ binary module for Garry's Mod using Premake for build configuration. It shows a basic Premake script that defines the module and its dependencies.

```lua
workspace "my_gmod_module"

    configurations { "Debug", "Release" }

    project "my_gmod_module"
        kind "Module"
        language "C++"
        cppdialect "C++17"

        files { "**.h", "**.cpp" }

        filter "configurations:Debug"
            defines { "DEBUG" }

        filter "configurations:Release"
            defines { "NDEBUG" }

        filter "system:windows"
            defines { "WINDOWS" }

```

--------------------------------

### IconEditor Icon Rendering and Setup

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A513972

Functions for rendering and setting up icons in an IconEditor, including layout options, refreshing, and updating from entities.

```Lua
AboveLayout
BestGuessLayout
FillAnimations
FullFrontalLayout
OriginLayout
Refresh
RenderIcon
RightLayout
SetDefaultLighting
SetFromEntity
SetIcon
UpdateEntity
```

--------------------------------

### GMod Documentation Categories

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A513972

A categorized list of documentation topics for GMod, covering various aspects of the game's development and functionality.

```lua
2D Rendering Functions
2D Rendering Hooks
3D Rendering Functions
3D Rendering Hooks
Base HUD Element List
Blocked ConCommands
Common Sounds
Common Weapon Models
CS:S Kill Icons
Cursors
Default Ammo Types
Default Effects
Default Fonts
Default Lists
Default Palette
DSP Presets
Entity Callbacks
File Search Paths
Flag Icon List
Global States
Gradients
Half-Life 2 Sounds List
Hint Class List
Lua Hooks Order
Material Flags
Post-Processing Materials
Render Hook Order
Shaders
Silkicons
VGUI and Derma Elements List
```

--------------------------------

### GMod Documentation Categories

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A554509

A categorized list of documentation topics for GMod, covering various aspects of the game's development and functionality.

```lua
2D Rendering Functions
2D Rendering Hooks
3D Rendering Functions
3D Rendering Hooks
Base HUD Element List
Blocked ConCommands
Common Sounds
Common Weapon Models
CS:S Kill Icons
Cursors
Default Ammo Types
Default Effects
Default Fonts
Default Lists
Default Palette
DSP Presets
Entity Callbacks
File Search Paths
Flag Icon List
Global States
Gradients
Half-Life 2 Sounds List
Hint Class List
Lua Hooks Order
Material Flags
Post-Processing Materials
Render Hook Order
Shaders
Silkicons
VGUI and Derma Elements List
```

--------------------------------

### IconEditor Icon Rendering and Setup

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A561175

Functions for rendering and setting up icons in an IconEditor, including layout options, refreshing, and updating from entities.

```Lua
AboveLayout
BestGuessLayout
FillAnimations
FullFrontalLayout
OriginLayout
Refresh
RenderIcon
RightLayout
SetDefaultLighting
SetFromEntity
SetIcon
UpdateEntity
```

--------------------------------

### GMod Documentation Categories

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519490

A categorized list of documentation topics for GMod, covering various aspects of the game's development and functionality.

```lua
2D Rendering Functions
2D Rendering Hooks
3D Rendering Functions
3D Rendering Hooks
Base HUD Element List
Blocked ConCommands
Common Sounds
Common Weapon Models
CS:S Kill Icons
Cursors
Default Ammo Types
Default Effects
Default Fonts
Default Lists
Default Palette
DSP Presets
Entity Callbacks
File Search Paths
Flag Icon List
Global States
Gradients
Half-Life 2 Sounds List
Hint Class List
Lua Hooks Order
Material Flags
Post-Processing Materials
Render Hook Order
Shaders
Silkicons
VGUI and Derma Elements List
```

--------------------------------

### IconEditor Icon Rendering and Setup

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A561175

Functions for rendering and setting up icons in an IconEditor, including layout options, refreshing, and updating from entities.

```Lua
AboveLayout
BestGuessLayout
FillAnimations
FullFrontalLayout
OriginLayout
Refresh
RenderIcon
RightLayout
SetDefaultLighting
SetFromEntity
SetIcon
UpdateEntity
```

--------------------------------

### DFileBrowser Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519166

Provides methods for interacting with the DFileBrowser GUI element, including file filtering, path manipulation, and UI setup.

```Lua
-- Called on double-clicking a file or folder
OnDoubleClick( )

-- Called on right-clicking a file or folder
OnRightClick( )

-- Called when a file or folder is selected
OnSelect( )

-- Clear the file browser content
Clear( )

-- Get the base folder for the browser
GetBaseFolder( )

-- Get the current folder path
GetCurrentFolder( )

-- Get the file types to be displayed
GetFileTypes( )

-- Get the folder tree node
GetFolderNode( )

-- Get model files
GetModels( )

-- Get the name of the selected item
GetName( )

-- Check if the file browser is open
GetOpen( )

-- Get the full path of the selected item
GetPath( )

-- Get the current search string
GetSearch( )

-- Set the base folder for the browser
SetBaseFolder( path )

-- Set the current folder path
SetCurrentFolder( path )

-- Set the file types to be displayed
SetFileTypes( types )

-- Set model files to be displayed
SetModels( models )

-- Set the name of the selected item
SetName( name )

-- Set whether the file browser is open
SetOpen( bool )

-- Set the path for the file browser
SetPath( path )

-- Set the search string
SetSearch( search )

-- Setup the file browser UI
Setup( )

-- Setup the list of files
SetupFiles( )

-- Setup the tree view for folders
SetupTree( )

-- Show a specific folder in the browser
ShowFolder( path )

-- Sort the displayed files
SortFiles( )
```

--------------------------------

### IconEditor Icon Rendering and Setup

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A554509

Functions for rendering and setting up icons in an IconEditor, including layout options, refreshing, and updating from entities.

```Lua
AboveLayout
BestGuessLayout
FillAnimations
FullFrontalLayout
OriginLayout
Refresh
RenderIcon
RightLayout
SetDefaultLighting
SetFromEntity
SetIcon
UpdateEntity
```

--------------------------------

### GMod Documentation Categories

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519166

A categorized list of documentation topics for GMod, covering various aspects of the game's development and functionality.

```lua
2D Rendering Functions
2D Rendering Hooks
3D Rendering Functions
3D Rendering Hooks
Base HUD Element List
Blocked ConCommands
Common Sounds
Common Weapon Models
CS:S Kill Icons
Cursors
Default Ammo Types
Default Effects
Default Fonts
Default Lists
Default Palette
DSP Presets
Entity Callbacks
File Search Paths
Flag Icon List
Global States
Gradients
Half-Life 2 Sounds List
Hint Class List
Lua Hooks Order
Material Flags
Post-Processing Materials
Render Hook Order
Shaders
Silkicons
VGUI and Derma Elements List
```

--------------------------------

### Lua Basics: Getting Started with LuaLS

Source: https://wiki.facepunch.com/gmod/Enums/FVPHYSICS~history

Introduces the basics of using LuaLS, a language server for Lua, to improve the development experience in Garry's Mod. This section likely covers setup and fundamental usage.

```lua
-- Example of a basic Lua script
print('Hello, Garry's Mod!')

```

--------------------------------

### IconEditor Icon Rendering and Setup

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A554509

Functions for rendering and setting up icons in an IconEditor, including layout options, refreshing, and updating from entities.

```Lua
AboveLayout
BestGuessLayout
FillAnimations
FullFrontalLayout
OriginLayout
Refresh
RenderIcon
RightLayout
SetDefaultLighting
SetFromEntity
SetIcon
UpdateEntity
```

--------------------------------

### GMod Documentation Categories

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A554509

A categorized list of documentation topics for GMod, covering various aspects of the game's development and functionality.

```lua
2D Rendering Functions
2D Rendering Hooks
3D Rendering Functions
3D Rendering Hooks
Base HUD Element List
Blocked ConCommands
Common Sounds
Common Weapon Models
CS:S Kill Icons
Cursors
Default Ammo Types
Default Effects
Default Fonts
Default Lists
Default Palette
DSP Presets
Entity Callbacks
File Search Paths
Flag Icon List
Global States
Gradients
Half-Life 2 Sounds List
Hint Class List
Lua Hooks Order
Material Flags
Post-Processing Materials
Render Hook Order
Shaders
Silkicons
VGUI and Derma Elements List
```

--------------------------------

### Player Movement and Prediction in Garry's Mod

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

This section explores player movement mechanics, gamemode creation, and the concept of prediction, including examples of how prediction is implemented.

```lua
-- Game Movement
-- Understanding and manipulating player movement.

-- Gamemode Creation
-- Building custom gamemodes that define gameplay rules.

-- Prediction
-- The concept of predicting player actions to reduce perceived latency.

-- Prediction Examples
-- Practical examples of prediction implementation in GMod.
```

--------------------------------

### Garry's Mod Addon Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A561175

Functions for managing addons, presets, and addon conflicts within Garry's Mod.

```Lua
CreateNewAddonPreset( name )
DeleteAddonPreset( name )
FireAddonConflicts( addonName )
GetAPIManifest( addonName )
GetAddonStatus( addonName )
ListAddonPresets()
LoadAddonPresets( filename )
RefreshAddonConflicts( addonName )
SaveAddonPresets( filename )
```

--------------------------------

### IconEditor Icon Rendering and Setup

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A552474

Functions for rendering and setting up icons in an IconEditor, including layout options, refreshing, and updating from entities.

```Lua
AboveLayout
BestGuessLayout
FillAnimations
FullFrontalLayout
OriginLayout
Refresh
RenderIcon
RightLayout
SetDefaultLighting
SetFromEntity
SetIcon
UpdateEntity
```

--------------------------------

### GMod Documentation Categories

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A526509

A categorized list of documentation topics for GMod, covering various aspects of the game's development and functionality.

```lua
2D Rendering Functions
2D Rendering Hooks
3D Rendering Functions
3D Rendering Hooks
Base HUD Element List
Blocked ConCommands
Common Sounds
Common Weapon Models
CS:S Kill Icons
Cursors
Default Ammo Types
Default Effects
Default Fonts
Default Lists
Default Palette
DSP Presets
Entity Callbacks
File Search Paths
Flag Icon List
Global States
Gradients
Half-Life 2 Sounds List
Hint Class List
Lua Hooks Order
Material Flags
Post-Processing Materials
Render Hook Order
Shaders
Silkicons
VGUI and Derma Elements List
```

--------------------------------

### GMod Lua Entity: PostEntityPaste

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519492

Called after entity data has been pasted. This function handles any setup required after pasting entity properties.

```lua
ENTITY:PostEntityPaste( pastedEntity )
```

--------------------------------

### GMod Documentation Categories

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517161

A categorized list of documentation topics for GMod, covering various aspects of the game's development and functionality.

```lua
2D Rendering Functions
2D Rendering Hooks
3D Rendering Functions
3D Rendering Hooks
Base HUD Element List
Blocked ConCommands
Common Sounds
Common Weapon Models
CS:S Kill Icons
Cursors
Default Ammo Types
Default Effects
Default Fonts
Default Lists
Default Palette
DSP Presets
Entity Callbacks
File Search Paths
Flag Icon List
Global States
Gradients
Half-Life 2 Sounds List
Hint Class List
Lua Hooks Order
Material Flags
Post-Processing Materials
Render Hook Order
Shaders
Silkicons
VGUI and Derma Elements List
```

--------------------------------

### IconEditor Icon Rendering and Setup

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A526509

Functions for rendering and setting up icons in an IconEditor, including layout options, refreshing, and updating from entities.

```Lua
AboveLayout
BestGuessLayout
FillAnimations
FullFrontalLayout
OriginLayout
Refresh
RenderIcon
RightLayout
SetDefaultLighting
SetFromEntity
SetIcon
UpdateEntity
```

--------------------------------

### GMod Documentation Categories

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517283

A categorized list of documentation topics for GMod, covering various aspects of the game's development and functionality.

```lua
2D Rendering Functions
2D Rendering Hooks
3D Rendering Functions
3D Rendering Hooks
Base HUD Element List
Blocked ConCommands
Common Sounds
Common Weapon Models
CS:S Kill Icons
Cursors
Default Ammo Types
Default Effects
Default Fonts
Default Lists
Default Palette
DSP Presets
Entity Callbacks
File Search Paths
Flag Icon List
Global States
Gradients
Half-Life 2 Sounds List
Hint Class List
Lua Hooks Order
Material Flags
Post-Processing Materials
Render Hook Order
Shaders
Silkicons
VGUI and Derma Elements List
```

--------------------------------

### IconEditor Icon Rendering and Setup

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A526509

Functions for rendering and setting up icons in an IconEditor, including layout options, refreshing, and updating from entities.

```Lua
AboveLayout
BestGuessLayout
FillAnimations
FullFrontalLayout
OriginLayout
Refresh
RenderIcon
RightLayout
SetDefaultLighting
SetFromEntity
SetIcon
UpdateEntity
```

--------------------------------

### IconEditor Icon Rendering and Setup

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A526509

Functions for rendering and setting up icons in an IconEditor, including layout options, refreshing, and updating from entities.

```Lua
AboveLayout
BestGuessLayout
FillAnimations
FullFrontalLayout
OriginLayout
Refresh
RenderIcon
RightLayout
SetDefaultLighting
SetFromEntity
SetIcon
UpdateEntity
```

--------------------------------

### GMod Documentation Categories

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A552474

A categorized list of documentation topics for GMod, covering various aspects of the game's development and functionality.

```lua
2D Rendering Functions
2D Rendering Hooks
3D Rendering Functions
3D Rendering Hooks
Base HUD Element List
Blocked ConCommands
Common Sounds
Common Weapon Models
CS:S Kill Icons
Cursors
Default Ammo Types
Default Effects
Default Fonts
Default Lists
Default Palette
DSP Presets
Entity Callbacks
File Search Paths
Flag Icon List
Global States
Gradients
Half-Life 2 Sounds List
Hint Class List
Lua Hooks Order
Material Flags
Post-Processing Materials
Render Hook Order
Shaders
Silkicons
VGUI and Derma Elements List
```

--------------------------------

### GMod Documentation Categories

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517283

A categorized list of documentation topics for GMod, covering various aspects of the game's development and functionality.

```lua
2D Rendering Functions
2D Rendering Hooks
3D Rendering Functions
3D Rendering Hooks
Base HUD Element List
Blocked ConCommands
Common Sounds
Common Weapon Models
CS:S Kill Icons
Cursors
Default Ammo Types
Default Effects
Default Fonts
Default Lists
Default Palette
DSP Presets
Entity Callbacks
File Search Paths
Flag Icon List
Global States
Gradients
Half-Life 2 Sounds List
Hint Class List
Lua Hooks Order
Material Flags
Post-Processing Materials
Render Hook Order
Shaders
Silkicons
VGUI and Derma Elements List
```

--------------------------------

### IconEditor Icon Rendering and Setup

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519490

Functions for rendering and setting up icons in an IconEditor, including layout options, refreshing, and updating from entities.

```Lua
AboveLayout
BestGuessLayout
FillAnimations
FullFrontalLayout
OriginLayout
Refresh
RenderIcon
RightLayout
SetDefaultLighting
SetFromEntity
SetIcon
UpdateEntity
```

--------------------------------

### IconEditor Icon Rendering and Setup

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517162

Functions for rendering and setting up icons in an IconEditor, including layout options, refreshing, and updating from entities.

```Lua
AboveLayout
BestGuessLayout
FillAnimations
FullFrontalLayout
OriginLayout
Refresh
RenderIcon
RightLayout
SetDefaultLighting
SetFromEntity
SetIcon
UpdateEntity
```

--------------------------------

### DFileBrowser Setup Functions

Source: https://wiki.facepunch.com/gmod/NPC%3AGetMinMoveCheckDist~history

Covers setup-related functions for `DFileBrowser`, including `SetupFiles` for populating the browser with files and `SetupTree` for initializing the directory tree view.

```Lua
-- Setting up the file list within the browser
FileBrowser:SetupFiles()

-- Setting up the directory tree view
-- FileBrowser:SetupTree()
```

--------------------------------

### IconEditor Icon Rendering and Setup

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517161

Functions for rendering and setting up icons in an IconEditor, including layout options, refreshing, and updating from entities.

```Lua
AboveLayout
BestGuessLayout
FillAnimations
FullFrontalLayout
OriginLayout
Refresh
RenderIcon
RightLayout
SetDefaultLighting
SetFromEntity
SetIcon
UpdateEntity
```

--------------------------------

### GMod Documentation Categories

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519490

A categorized list of documentation topics for GMod, covering various aspects of the game's development and functionality.

```lua
2D Rendering Functions
2D Rendering Hooks
3D Rendering Functions
3D Rendering Hooks
Base HUD Element List
Blocked ConCommands
Common Sounds
Common Weapon Models
CS:S Kill Icons
Cursors
Default Ammo Types
Default Effects
Default Fonts
Default Lists
Default Palette
DSP Presets
Entity Callbacks
File Search Paths
Flag Icon List
Global States
Gradients
Half-Life 2 Sounds List
Hint Class List
Lua Hooks Order
Material Flags
Post-Processing Materials
Render Hook Order
Shaders
Silkicons
VGUI and Derma Elements List
```

--------------------------------

### Package API

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A526509

Functions for managing loaded Lua packages.

```APIDOC
## Package API

### Description
Provides functionality for managing Lua packages.

### Endpoints
- `package.loaded`: A table containing all currently loaded packages.
- `package.seeall(table)`: Makes all fields of the global environment visible within the given table.

```

--------------------------------

### GMod Documentation Categories

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A552474

A categorized list of documentation topics for GMod, covering various aspects of the game's development and functionality.

```lua
2D Rendering Functions
2D Rendering Hooks
3D Rendering Functions
3D Rendering Hooks
Base HUD Element List
Blocked ConCommands
Common Sounds
Common Weapon Models
CS:S Kill Icons
Cursors
Default Ammo Types
Default Effects
Default Fonts
Default Lists
Default Palette
DSP Presets
Entity Callbacks
File Search Paths
Flag Icon List
Global States
Gradients
Half-Life 2 Sounds List
Hint Class List
Lua Hooks Order
Material Flags
Post-Processing Materials
Render Hook Order
Shaders
Silkicons
VGUI and Derma Elements List
```

--------------------------------

### Garry's Mod Basics - Getting Started

Source: https://wiki.facepunch.com/gmod/GM%3AWorkshopSubscriptionsProgress~edit

Provides a foundational guide for new users starting with Garry's Mod development. It covers essential concepts like the game's structure, basic Lua scripting, and common development tools.

```text
To get started with Garry's Mod development:

1.  **Install Garry's Mod:** Ensure you have the game installed via Steam.
2.  **Locate the Addons Folder:** Find your `garrysmod/addons/` directory.
3.  **Create an Addon Folder:** Inside `addons/`, create a new folder for your addon (e.g., `my_first_addon`).
4.  **Create Lua Scripts:** Inside your addon folder, create a `lua/` directory, and then subdirectories like `autorun/server/` or `autorun/client/` to place your `.lua` files.
5.  **Learn Basic Lua:** Familiarize yourself with Lua syntax, variables, functions, and control structures.
6.  **Use the Developer Console:** Press `~` (tilde) in-game to open the console for commands and error messages.
7.  **Explore Hooks:** Understand how to use `hook.Add` to run code in response to game events.

Start with simple modifications and gradually explore more complex features like entity creation and networking.
```

--------------------------------

### GMod Documentation Categories

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

A categorized list of documentation topics for GMod, covering various aspects of the game's development and functionality.

```lua
2D Rendering Functions
2D Rendering Hooks
3D Rendering Functions
3D Rendering Hooks
Base HUD Element List
Blocked ConCommands
Common Sounds
Common Weapon Models
CS:S Kill Icons
Cursors
Default Ammo Types
Default Effects
Default Fonts
Default Lists
Default Palette
DSP Presets
Entity Callbacks
File Search Paths
Flag Icon List
Global States
Gradients
Half-Life 2 Sounds List
Hint Class List
Lua Hooks Order
Material Flags
Post-Processing Materials
Render Hook Order
Shaders
Silkicons
VGUI and Derma Elements List
```

--------------------------------

### Garry's Mod Lua Basics - Getting Started

Source: https://wiki.facepunch.com/gmod/CEffectData%3ASetMaterialIndex~diff%3A527636

This guide provides an introduction to the basics of Lua programming for Garry's Mod.

```text
Basics - Getting Started
```

--------------------------------

### GMod Documentation Categories

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A561175

A categorized list of documentation topics for GMod, covering various aspects of the game's development and functionality.

```lua
2D Rendering Functions
2D Rendering Hooks
3D Rendering Functions
3D Rendering Hooks
Base HUD Element List
Blocked ConCommands
Common Sounds
Common Weapon Models
CS:S Kill Icons
Cursors
Default Ammo Types
Default Effects
Default Fonts
Default Lists
Default Palette
DSP Presets
Entity Callbacks
File Search Paths
Flag Icon List
Global States
Gradients
Half-Life 2 Sounds List
Hint Class List
Lua Hooks Order
Material Flags
Post-Processing Materials
Render Hook Order
Shaders
Silkicons
VGUI and Derma Elements List
```

--------------------------------

### Render API - View Setup

Source: https://wiki.facepunch.com/gmod/team~edit

Functions to get view setup information.

```APIDOC
## Render API - View Setup

### Description
Retrieves the current view setup parameters, which define the camera's perspective and projection.

### Methods
- GetViewSetup
```

--------------------------------

### opt.start - JIT Module

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A526509

Starts the JIT compiler's optimization process. This function is part of the JIT optimization toolkit.

```lua
jit.opt.start("level=2")
```

--------------------------------

### GMod Lua Entity: OnReloaded

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519492

Called when the entity's data or state has been reloaded, for example, after a save/load operation. This ensures consistent entity state.

```lua
ENTITY:OnReloaded( )
```

--------------------------------

### GMod Documentation Categories

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517162

A categorized list of documentation topics for GMod, covering various aspects of the game's development and functionality.

```lua
2D Rendering Functions
2D Rendering Hooks
3D Rendering Functions
3D Rendering Hooks
Base HUD Element List
Blocked ConCommands
Common Sounds
Common Weapon Models
CS:S Kill Icons
Cursors
Default Ammo Types
Default Effects
Default Fonts
Default Lists
Default Palette
DSP Presets
Entity Callbacks
File Search Paths
Flag Icon List
Global States
Gradients
Half-Life 2 Sounds List
Hint Class List
Lua Hooks Order
Material Flags
Post-Processing Materials
Render Hook Order
Shaders
Silkicons
VGUI and Derma Elements List
```

--------------------------------

### Game Initialization and Data: Initialize, SetupDataTables

Source: https://wiki.facepunch.com/gmod/PathFollower%3AGetStart~edit

Initialize is typically called when a script or entity is first created, performing setup tasks. SetupDataTables is used to define and register data tables for network synchronization.

```lua
function Initialize() end
function SetupDataTables() end
```

--------------------------------

### Weapon Setup Data Tables Function

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A526509

Used to define and register data tables for networked synchronization of weapon properties. Essential for multiplayer consistency.

```Lua
function SetupDataTables(wep)
  -- Setup networked data tables
end
```

--------------------------------

### NPC Navigation Goal Setting

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519166

Functions for setting navigation goals for NPCs, including specific positions, targets, random locations, or wander points. These functions guide NPC pathfinding and movement.

```Lua
NavSetGoal( npc, pos )
NavSetGoalPos( npc, pos )
NavSetGoalTarget( npc, targetEnt )
NavSetRandomGoal( npc )
NavSetWanderGoal( npc )
```

--------------------------------

### Garry's Mod - Development Environment Setup

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

This provides instructions on setting up Visual Studio for the creation of Garry's Mod binary modules.

```cpp
// Setting Visual Studio Up for Making Binary Modules
// Configuration steps required in Visual Studio to compile C++ modules for GMod.
```

--------------------------------

### GMod Documentation Categories

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519166

A categorized list of documentation topics for GMod, covering various aspects of the game's development and functionality.

```lua
2D Rendering Functions
2D Rendering Hooks
3D Rendering Functions
3D Rendering Hooks
Base HUD Element List
Blocked ConCommands
Common Sounds
Common Weapon Models
CS:S Kill Icons
Cursors
Default Ammo Types
Default Effects
Default Fonts
Default Lists
Default Palette
DSP Presets
Entity Callbacks
File Search Paths
Flag Icon List
Global States
Gradients
Half-Life 2 Sounds List
Hint Class List
Lua Hooks Order
Material Flags
Post-Processing Materials
Render Hook Order
Shaders
Silkicons
VGUI and Derma Elements List
```

--------------------------------

### Package Management API

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A513972

This section covers functions for managing loaded packages and viewing all available packages.

```APIDOC
## Package Management API

### Description
Provides functions for managing loaded packages and viewing all available packages within the game environment.

### Endpoints

- **GET /package/loaded**
  - Returns a list of all currently loaded packages.

- **GET /package/seeall**
  - Retrieves information about all available packages.
```

--------------------------------

### GMod Localization: Basic .properties format

Source: https://wiki.facepunch.com/gmod/Addon_Localization~diff%3A528529

Example of a .properties file used for localization in Garry's Mod. Lines starting with '#' are comments. Key-value pairs are separated by '='.

```properties
spawnmenu.content_tab=Spawnlists
spawnmenu.category.npcs=NPCs
spawnmenu.category.addons=Addons
spawnmenu.category.weapons=Weapons
spawnmenu.category.postprocess=Post Process
spawnmenu.category.your_spawnlists=Your Spawnlists
spawnmenu.category.addon_spawnlists=Addon Spawnlists
spawnmenu.category.games=Games
spawnmenu.category.browse=Browse
spawnmenu.category.entities=Entities
spawnmenu.category.vehicles=Vehicles
spawnmenu.category.creations=Creations
spawnmenu.category.dupes=Dupes
spawnmenu.category.saves=Saves
```

--------------------------------

### GWEN UI Utility and Control Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A561175

Miscellaneous utility functions for GWEN, including loading controls, executing code, managing focus, and interacting with the browser.

```Lua
Exec()
Find()
GetClassName()
GetHTMLMaterial()
GetDockMargin()
GetDockPadding()
GetFont()
GetHTMLMaterial()
GetSkin()
GetTable()
GetTooltip()
GetTooltipDelay()
GetTooltipPanel()
GetValidReceiverSlot()
GetValue()
GoBack()
GoForward()
GoToHistoryOffset()
GotoTextEnd()
GotoTextStart()
GWEN_SetCheckboxText()
GWEN_SetControlName()
GWEN_SetDock()
GWEN_SetHorizontalAlign()
GWEN_SetMargin()
GWEN_SetMax()
GWEN_SetMin()
GWEN_SetPosition()
GWEN_SetSize()
GWEN_SetText()
Hide()
InvalidateLayout()
IsLoading()
IsMarkedForDeletion()
IsPopup()
IsSelectable()
IsSelected()
IsWorldClicker()
LerpPositions()
LoadControlsFromFile()
LoadControlsFromString()
LoadGWENFile()
LoadGWENString()
LoadTGAImage()
LocalCursorPos()
LocalToScreen()
MoveToAfter()
NewAnimation()
NewObject()
NewObjectCallback()
OpenURL()
ParentToHUD()
Paste()
PositionLabel()
Prepare()
Queue()
RebuildSpawnIcon()
RebuildSpawnIconEx()
Refresh()
Remove()
ResetAllFades()
RunJavascript()
SaveUndoState()
ScreenToLocal()
SelectAll()
SelectAllOnFocus()
SelectAllText()
SelectNone()
SetAllowNonAsciiCharacters()
SetAnimationEnabled()
SetDrawOnTop()
SetFocusTopLevel()
SetHeight()
SetKeyBoardInputEnabled()
SetMinimumSize()
SetOpenLinksExternally()
SetPlayer()
SetRenderInScreenshots()
SetSelectable()
SetSelected()
SetSpawnIcon()
SetSteamID()
SetTabPosition()
SetTerm()
SetTextInset()
SetTextSelectionColors()
SetToFullHeight()
SetTooltip()
SetTooltipDelay()
SetTooltipPanel()
SetTooltipPanelOverride()
SetUnderlineFont()
SetURL()
SetVerticalScrollbarEnabled()
SetWide()
SetWidth()
SetWorldClicker()
SetX()
SetY()
SetZPos()
SizeTo()
SlideDown()
SlideUp()
Stop()
StopLoading()
ToggleSelection()
Undo()
UnselectAll()
```

--------------------------------

### GMod Lua Entity: AddOutputFromKeyValue

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519492

Adds an output to an entity that is triggered when a specific keyvalue changes. This is useful for reacting to configuration changes or initial entity setup.

```lua
ENTITY:AddOutputFromKeyValue( outputName, keyName, parameter, delay, maxUses, activator, caller, nViaEntity )
```

--------------------------------

### HTTP API

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Allows making HTTP requests, including GET (Fetch) and POST requests.

```APIDOC
## Fetch

### Description
Fetches data from a URL using an HTTP GET request.

### Method
N/A

### Endpoint
N/A

## Post

### Description
Sends data to a URL using an HTTP POST request.

### Method
N/A

### Endpoint
N/A
```

--------------------------------

### GMod Documentation Categories

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

A categorized list of documentation topics for GMod, covering various aspects of the game's development and functionality.

```lua
2D Rendering Functions
2D Rendering Hooks
3D Rendering Functions
3D Rendering Hooks
Base HUD Element List
Blocked ConCommands
Common Sounds
Common Weapon Models
CS:S Kill Icons
Cursors
Default Ammo Types
Default Effects
Default Fonts
Default Lists
Default Palette
DSP Presets
Entity Callbacks
File Search Paths
Flag Icon List
Global States
Gradients
Half-Life 2 Sounds List
Hint Class List
Lua Hooks Order
Material Flags
Post-Processing Materials
Render Hook Order
Shaders
Silkicons
VGUI and Derma Elements List
```

--------------------------------

### Creating Binary Modules with Rust

Source: https://wiki.facepunch.com/gmod/Entity%3AGetNetworked2Bool~history

This guide explains how to create Garry's Mod binary modules using the Rust programming language. It includes setup instructions and examples for integrating Rust code with GMod.

```Rust
// src/lib.rs
#[no_mangle]
pub extern "C" fn gmod_init() {
    println!("Rust module loaded!");
}

// Cargo.toml
[package]
name = "my_rust_module"
version = "0.1.0"
edition = "2021"

[lib]
crate-type = ["cdylib"]
```

--------------------------------

### Garry's Mod Entity Lifecycle Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A526509

This snippet details functions related to the lifecycle of entities in Garry's Mod, including initialization, data table setup, and spawning.

```lua
PreEntityCopy
RunAI
RunEngineTask
RunTask
ScheduleFinished
SelectSchedule
SetAutomaticFrameAdvance
SetTask
SetupDataTables
SpawnFunction
StartEngineSchedule
StartEngineTask
StartSchedule
StartTask
StartTouch
StoreOutput
TaskFinished
TaskTime
TestCollision
Think
Touch
TranslateActivity
TranslateNavGoal
TranslateSchedule
TriggerOutput
UpdateTransmitState
Use
```

--------------------------------

### GMod Documentation Categories

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517162

A categorized list of documentation topics for GMod, covering various aspects of the game's development and functionality.

```lua
2D Rendering Functions
2D Rendering Hooks
3D Rendering Functions
3D Rendering Hooks
Base HUD Element List
Blocked ConCommands
Common Sounds
Common Weapon Models
CS:S Kill Icons
Cursors
Default Ammo Types
Default Effects
Default Fonts
Default Lists
Default Palette
DSP Presets
Entity Callbacks
File Search Paths
Flag Icon List
Global States
Gradients
Half-Life 2 Sounds List
Hint Class List
Lua Hooks Order
Material Flags
Post-Processing Materials
Render Hook Order
Shaders
Silkicons
VGUI and Derma Elements List
```

--------------------------------

### Garry's Mod Lua: Basics - Getting Started

Source: https://wiki.facepunch.com/gmod/GM%3AHUDWeaponPickedUp~history

A foundational guide for new Garry's Mod scripters, introducing the basics of Lua programming within the GMod environment. It covers essential syntax, variable types, and common operations.

```lua
-- Example of a variable declaration and output
local playerName = "Player1"
print("Hello, " .. playerName .. "!")

-- Example of a simple function
local function AddNumbers(a, b)
    return a + b
end

local result = AddNumbers(5, 10)
print("The sum is: " .. result)
```

--------------------------------

### Get Developer Guides

Source: https://wiki.facepunch.com/gmod/WorkshopFileBase%3APublish~history

Retrieves a list of developer guides available on the Garry's Mod Wiki.

```APIDOC
## GET /websites/wiki_facepunch_gmod/developer-guides

### Description
Retrieves a list of developer guides available on the Garry's Mod Wiki.

### Method
GET

### Endpoint
/websites/wiki_facepunch_gmod/developer-guides

### Parameters
#### Query Parameters
- **category** (string) - Optional - Filter guides by category (e.g., "Lua Concepts", "Networking").

### Response
#### Success Response (200)
- **guides** (array) - An array of developer guide titles.

#### Response Example
```json
{
  "guides": [
    "Operators & Aliases",
    "Auto Refresh/HotLoading",
    "Global Variables",
    "Lua Editors",
    "Lua Error Explanation",
    "Lua Folder Structure",
    "Lua Loading Order",
    "References",
    "States / Realms",
    "Understanding AddCSLuaFile and include"
  ]
}
```
```

--------------------------------

### GMod Documentation Categories

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A561175

A categorized list of documentation topics for GMod, covering various aspects of the game's development and functionality.

```lua
2D Rendering Functions
2D Rendering Hooks
3D Rendering Functions
3D Rendering Hooks
Base HUD Element List
Blocked ConCommands
Common Sounds
Common Weapon Models
CS:S Kill Icons
Cursors
Default Ammo Types
Default Effects
Default Fonts
Default Lists
Default Palette
DSP Presets
Entity Callbacks
File Search Paths
Flag Icon List
Global States
Gradients
Half-Life 2 Sounds List
Hint Class List
Lua Hooks Order
Material Flags
Post-Processing Materials
Render Hook Order
Shaders
Silkicons
VGUI and Derma Elements List
```

--------------------------------

### GMod UTIL: IsBinaryModuleInstalled

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517283

Checks if a specific binary module is installed and available for use. Binary modules often provide performance-critical functionality. It takes the module name as a string.

```lua
function util.IsBinaryModuleInstalled( moduleName )
end
```

--------------------------------

### Garry's Mod File and Download Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517161

Functions for managing downloaded files, checking file details, and retrieving lists of downloadable content in Garry's Mod.

```Lua
GetDefaultLoadingHTML()
GetDemoFileDetails( filename )
GetDownloadables()
GetSaveFileDetails( filename )
NumDownloadables()
```

--------------------------------

### Garry's Mod: Rendering - Get View and Setup Functions

Source: https://wiki.facepunch.com/gmod/PANEL%3ASetPaintedManually

Functions for retrieving information about the current rendering view and setup. This includes getting the DirectX level, HDR status, and the overall view setup parameters.

```lua
GetDXLevel()
GetHDREnabled()
GetViewSetup()
```

--------------------------------

### Garry's Mod File and Download Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A561175

Functions for managing downloaded files, checking file details, and retrieving lists of downloadable content in Garry's Mod.

```Lua
GetDefaultLoadingHTML()
GetDemoFileDetails( filename )
GetDownloadables()
GetSaveFileDetails( filename )
NumDownloadables()
```

--------------------------------

### Workshop File Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A513972

Utilities for interacting with Garry's Mod Workshop files, including fetching subscribed items, publishing content, and retrieving user information.

```Lua
-- Example: Fetching subscribed workshop items
WorkshopFileBase.FetchSubscribed()

-- Example: Publishing a workshop file (requires more context and parameters)
-- WorkshopFileBase.Publish(filePath, title, description, tags)
```

--------------------------------

### GMod Lua: Conditional Script Loading

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

These examples show how to ensure Lua code only runs on the client or server. This is crucial for managing script execution in multiplayer environments and separating client-specific or server-specific logic.

```lua
if CLIENT then
  /*Your clienside script here*/
end
```

```lua
if SERVER then
  /*Your serverside script here*/
end
```

--------------------------------

### Get Player Guides

Source: https://wiki.facepunch.com/gmod/WorkshopFileBase%3APublish~history

Retrieves a list of player guides available on the Garry's Mod Wiki.

```APIDOC
## GET /websites/wiki_facepunch_gmod/player-guides

### Description
Retrieves a list of player guides available on the Garry's Mod Wiki.

### Method
GET

### Endpoint
/websites/wiki_facepunch_gmod/player-guides

### Parameters
#### Query Parameters
- **category** (string) - Optional - Filter guides by category (e.g., "Addons", "Game Modes").

### Response
#### Success Response (200)
- **guides** (array) - An array of player guide titles.

#### Response Example
```json
{
  "guides": [
    "Addons",
    "Addons Menu",
    "Addons Usage",
    "FAQ",
    "Finding a Multiplayer Game",
    "How To - Physics Gun (Physgun)",
    "Main Menu",
    "Opening The Spawnmenu",
    "Problems Menu",
    "Quick Start",
    "Spawning Props",
    "The Context Menu",
    "Using Tools"
  ]
}
```
```

--------------------------------

### Lua: Conditional Script Loading (Client/Server)

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519490

These examples show how to conditionally execute Lua code based on whether the script is running on the client or the server. This is crucial for managing shared, client-only, and server-only script logic.

```lua
if CLIENT then 
  --Your clientside script here
end
```

```lua
if SERVER then 
  --Your serverside script here
end
```

--------------------------------

### Workshop File Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

Utilities for interacting with Garry's Mod Workshop files, including fetching subscribed items, publishing content, and retrieving user information.

```Lua
-- Example: Fetching subscribed workshop items
WorkshopFileBase.FetchSubscribed()

-- Example: Publishing a workshop file (requires more context and parameters)
-- WorkshopFileBase.Publish(filePath, title, description, tags)
```

--------------------------------

### Garry's Mod File and Download Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A554509

Functions for managing downloaded files, checking file details, and retrieving lists of downloadable content in Garry's Mod.

```Lua
GetDefaultLoadingHTML()
GetDemoFileDetails( filename )
GetDownloadables()
GetSaveFileDetails( filename )
NumDownloadables()
```

--------------------------------

### DKillIcon Methods

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Simple methods for getting and setting the name of a DKillIcon.

```Lua
DKillIcon:GetName()
DKillIcon:SetName()
```

--------------------------------

### Garry's Mod File and Download Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A552474

Functions for managing downloaded files, checking file details, and retrieving lists of downloadable content in Garry's Mod.

```Lua
GetDefaultLoadingHTML()
GetDemoFileDetails( filename )
GetDownloadables()
GetSaveFileDetails( filename )
NumDownloadables()
```

--------------------------------

### GMod Lua: Running Scripts via Console Command

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519166

This example shows the console command used to execute a Lua script file in Garry's Mod. It assumes the script is named 'helloworld.lua' and is accessible by the game.

```bash
lua_openscript helloworld.lua
```

--------------------------------

### Garry's Mod File and Download Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517162

Functions for managing downloaded files, checking file details, and retrieving lists of downloadable content in Garry's Mod.

```Lua
GetDefaultLoadingHTML()
GetDemoFileDetails( filename )
GetDownloadables()
GetSaveFileDetails( filename )
NumDownloadables()
```

--------------------------------

### GWEN UI Utility and Control Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517283

Miscellaneous utility functions for GWEN, including loading controls, executing code, managing focus, and interacting with the browser.

```Lua
Exec()
Find()
GetClassName()
GetHTMLMaterial()
GetDockMargin()
GetDockPadding()
GetFont()
GetHTMLMaterial()
GetSkin()
GetTable()
GetTooltip()
GetTooltipDelay()
GetTooltipPanel()
GetValidReceiverSlot()
GetValue()
GoBack()
GoForward()
GoToHistoryOffset()
GotoTextEnd()
GotoTextStart()
GWEN_SetCheckboxText()
GWEN_SetControlName()
GWEN_SetDock()
GWEN_SetHorizontalAlign()
GWEN_SetMargin()
GWEN_SetMax()
GWEN_SetMin()
GWEN_SetPosition()
GWEN_SetSize()
GWEN_SetText()
Hide()
InvalidateLayout()
IsLoading()
IsMarkedForDeletion()
IsPopup()
IsSelectable()
IsSelected()
IsWorldClicker()
LerpPositions()
LoadControlsFromFile()
LoadControlsFromString()
LoadGWENFile()
LoadGWENString()
LoadTGAImage()
LocalCursorPos()
LocalToScreen()
MoveToAfter()
NewAnimation()
NewObject()
NewObjectCallback()
OpenURL()
ParentToHUD()
Paste()
PositionLabel()
Prepare()
Queue()
RebuildSpawnIcon()
RebuildSpawnIconEx()
Refresh()
Remove()
ResetAllFades()
RunJavascript()
SaveUndoState()
ScreenToLocal()
SelectAll()
SelectAllOnFocus()
SelectAllText()
SelectNone()
SetAllowNonAsciiCharacters()
SetAnimationEnabled()
SetDrawOnTop()
SetFocusTopLevel()
SetHeight()
SetKeyBoardInputEnabled()
SetMinimumSize()
SetOpenLinksExternally()
SetPlayer()
SetRenderInScreenshots()
SetSelectable()
SetSelected()
SetSpawnIcon()
SetSteamID()
SetTabPosition()
SetTerm()
SetTextInset()
SetTextSelectionColors()
SetToFullHeight()
SetTooltip()
SetTooltipDelay()
SetTooltipPanel()
SetTooltipPanelOverride()
SetUnderlineFont()
SetURL()
SetVerticalScrollbarEnabled()
SetWide()
SetWidth()
SetWorldClicker()
SetX()
SetY()
SetZPos()
SizeTo()
SlideDown()
SlideUp()
Stop()
StopLoading()
ToggleSelection()
Undo()
UnselectAll()
```

--------------------------------

### Camera Manipulation

Source: https://wiki.facepunch.com/gmod/GM%3APlayerSpawn~history

Functions for controlling the game's camera, including applying screen shakes, starting and ending different camera views (2D, 3D, Orthographic). Allows for dynamic camera effects and custom view setups.

```lua
-- Apply a screen shake effect
-- cam.ApplyShake(amplitude, frequency, duration)
-- cam.ApplyShake(5, 10, 2)

-- Start a 3D camera view
-- cam.Start3D()

-- Set the camera to ignore depth (Z-buffer)
-- cam.IgnoreZ(true)

-- Push and pop model matrices for specific transformations
-- local modelMatrix = cam.GetModelMatrix()
-- cam.PushModelMatrix(modelMatrix)
-- ... perform camera transformations ...
-- cam.PopModelMatrix()

-- End the current camera view
-- cam.End()
```

--------------------------------

### GWEN UI Utility and Control Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519490

Miscellaneous utility functions for GWEN, including loading controls, executing code, managing focus, and interacting with the browser.

```Lua
Exec()
Find()
GetClassName()
GetHTMLMaterial()
GetDockMargin()
GetDockPadding()
GetFont()
GetHTMLMaterial()
GetSkin()
GetTable()
GetTooltip()
GetTooltipDelay()
GetTooltipPanel()
GetValidReceiverSlot()
GetValue()
GoBack()
GoForward()
GoToHistoryOffset()
GotoTextEnd()
GotoTextStart()
GWEN_SetCheckboxText()
GWEN_SetControlName()
GWEN_SetDock()
GWEN_SetHorizontalAlign()
GWEN_SetMargin()
GWEN_SetMax()
GWEN_SetMin()
GWEN_SetPosition()
GWEN_SetSize()
GWEN_SetText()
Hide()
InvalidateLayout()
IsLoading()
IsMarkedForDeletion()
IsPopup()
IsSelectable()
IsSelected()
IsWorldClicker()
LerpPositions()
LoadControlsFromFile()
LoadControlsFromString()
LoadGWENFile()
LoadGWENString()
LoadTGAImage()
LocalCursorPos()
LocalToScreen()
MoveToAfter()
NewAnimation()
NewObject()
NewObjectCallback()
OpenURL()
ParentToHUD()
Paste()
PositionLabel()
Prepare()
Queue()
RebuildSpawnIcon()
RebuildSpawnIconEx()
Refresh()
Remove()
ResetAllFades()
RunJavascript()
SaveUndoState()
ScreenToLocal()
SelectAll()
SelectAllOnFocus()
SelectAllText()
SelectNone()
SetAllowNonAsciiCharacters()
SetAnimationEnabled()
SetDrawOnTop()
SetFocusTopLevel()
SetHeight()
SetKeyBoardInputEnabled()
SetMinimumSize()
SetOpenLinksExternally()
SetPlayer()
SetRenderInScreenshots()
SetSelectable()
SetSelected()
SetSpawnIcon()
SetSteamID()
SetTabPosition()
SetTerm()
SetTextInset()
SetTextSelectionColors()
SetToFullHeight()
SetTooltip()
SetTooltipDelay()
SetTooltipPanel()
SetTooltipPanelOverride()
SetUnderlineFont()
SetURL()
SetVerticalScrollbarEnabled()
SetWide()
SetWidth()
SetWorldClicker()
SetX()
SetY()
SetZPos()
SizeTo()
SlideDown()
SlideUp()
Stop()
StopLoading()
ToggleSelection()
Undo()
UnselectAll()
```

--------------------------------

### GWEN UI Utility and Control Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

Miscellaneous utility functions for GWEN, including loading controls, executing code, managing focus, and interacting with the browser.

```Lua
Exec()
Find()
GetClassName()
GetHTMLMaterial()
GetDockMargin()
GetDockPadding()
GetFont()
GetHTMLMaterial()
GetSkin()
GetTable()
GetTooltip()
GetTooltipDelay()
GetTooltipPanel()
GetValidReceiverSlot()
GetValue()
GoBack()
GoForward()
GoToHistoryOffset()
GotoTextEnd()
GotoTextStart()
GWEN_SetCheckboxText()
GWEN_SetControlName()
GWEN_SetDock()
GWEN_SetHorizontalAlign()
GWEN_SetMargin()
GWEN_SetMax()
GWEN_SetMin()
GWEN_SetPosition()
GWEN_SetSize()
GWEN_SetText()
Hide()
InvalidateLayout()
IsLoading()
IsMarkedForDeletion()
IsPopup()
IsSelectable()
IsSelected()
IsWorldClicker()
LerpPositions()
LoadControlsFromFile()
LoadControlsFromString()
LoadGWENFile()
LoadGWENString()
LoadTGAImage()
LocalCursorPos()
LocalToScreen()
MoveToAfter()
NewAnimation()
NewObject()
NewObjectCallback()
OpenURL()
ParentToHUD()
Paste()
PositionLabel()
Prepare()
Queue()
RebuildSpawnIcon()
RebuildSpawnIconEx()
Refresh()
Remove()
ResetAllFades()
RunJavascript()
SaveUndoState()
ScreenToLocal()
SelectAll()
SelectAllOnFocus()
SelectAllText()
SelectNone()
SetAllowNonAsciiCharacters()
SetAnimationEnabled()
SetDrawOnTop()
SetFocusTopLevel()
SetHeight()
SetKeyBoardInputEnabled()
SetMinimumSize()
SetOpenLinksExternally()
SetPlayer()
SetRenderInScreenshots()
SetSelectable()
SetSelected()
SetSpawnIcon()
SetSteamID()
SetTabPosition()
SetTerm()
SetTextInset()
SetTextSelectionColors()
SetToFullHeight()
SetTooltip()
SetTooltipDelay()
SetTooltipPanel()
SetTooltipPanelOverride()
SetUnderlineFont()
SetURL()
SetVerticalScrollbarEnabled()
SetWide()
SetWidth()
SetWorldClicker()
SetX()
SetY()
SetZPos()
SizeTo()
SlideDown()
SlideUp()
Stop()
StopLoading()
ToggleSelection()
Undo()
UnselectAll()
```

--------------------------------

### Garry's Mod Lua: Sound Reference - Creating Looping Sounds

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A561175

Guides on how to create and play looping sounds in Garry's Mod using the sound library. This is essential for background music or ambient sounds.

```Lua
local soundPath = "sound/my_looping_sound.wav"
local soundHandle = CreateSound("local", soundPath)

if soundHandle then
    soundHandle:SetLooping(true)
    soundHandle:Play()
end

-- To stop the sound:
-- soundHandle:Stop()
```

--------------------------------

### Package API

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A528523

Functions for managing loaded packages.

```APIDOC
## Package API

### Description
Provides utilities for managing Lua packages, including checking if a package is loaded and listing all available packages.

### Endpoints
- **package.loaded**: A table containing all currently loaded packages.
- **package.seeall**: Sets the package.loaded table to `_G`.
```

--------------------------------

### Workshop File Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517161

Utilities for interacting with Garry's Mod Workshop files, including fetching subscribed items, publishing content, and retrieving user information.

```Lua
-- Example: Fetching subscribed workshop items
WorkshopFileBase.FetchSubscribed()

-- Example: Publishing a workshop file (requires more context and parameters)
-- WorkshopFileBase.Publish(filePath, title, description, tags)
```

--------------------------------

### Create Binary Modules: Premake Guide

Source: https://wiki.facepunch.com/gmod/GM%3AShowHelp~history

Details how to configure Premake for building Garry's Mod binary modules, outlining the project setup and GMod-specific configurations.

```lua
-- Premake5 setup for Garry's Mod Binary Module

workspace "MyGmodModule"
    architecture "x86_64"
    configurations { "Debug", "Release" }
    
    outputdir "bin/%{cfg.buildcfg}"

    -- Define your module project
    project "MyGmodModule"
        kind "SharedLib"
        language "C++"
        cppdialect "C++17"
        staticruntime "off"

        targetdir ("../lua/bin/%{cfg.buildcfg}")
        objdir ("../bin/obj/%{cfg.buildcfg}/%{myproject.name}")

        -- Include Garry's Mod headers
        includedirs {
            "../garrysmod/garrysmod/lua/includes",
            "../garrysmod/garrysmod/lua/interface",
            -- Add other GMod include paths as needed
        }

        -- Source files for your module
        files {
            "src/**.h",
            "src/**.cpp",
            -- Add other source files here
        }

        -- Link against GMod libraries (adjust paths as necessary)
        links {
            "GarrysMod.lib", -- For Windows
            -- "libGarrysMod.so", -- For Linux
            -- Add other GMod libraries
        }

        filter "configurations:Debug"
            symbols "On"

        filter "configurations:Release"
            optimize "On"

```

--------------------------------

### Weapon Get Tracer Origin Function

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A526509

Determines the starting point for bullet tracer effects. This function ensures tracers originate correctly from the weapon's barrel.

```Lua
function GetTracerOrigin(ply, wep, pos, ang)
  -- Return the tracer origin
end
```

--------------------------------

### GMod Entity: GetClass

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Gets the class name of the entity. Returns a string.

```Lua
Entity:GetClass()
```

--------------------------------

### GWEN UI Utility and Control Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A552474

Miscellaneous utility functions for GWEN, including loading controls, executing code, managing focus, and interacting with the browser.

```Lua
Exec()
Find()
GetClassName()
GetHTMLMaterial()
GetDockMargin()
GetDockPadding()
GetFont()
GetHTMLMaterial()
GetSkin()
GetTable()
GetTooltip()
GetTooltipDelay()
GetTooltipPanel()
GetValidReceiverSlot()
GetValue()
GoBack()
GoForward()
GoToHistoryOffset()
GotoTextEnd()
GotoTextStart()
GWEN_SetCheckboxText()
GWEN_SetControlName()
GWEN_SetDock()
GWEN_SetHorizontalAlign()
GWEN_SetMargin()
GWEN_SetMax()
GWEN_SetMin()
GWEN_SetPosition()
GWEN_SetSize()
GWEN_SetText()
Hide()
InvalidateLayout()
IsLoading()
IsMarkedForDeletion()
IsPopup()
IsSelectable()
IsSelected()
IsWorldClicker()
LerpPositions()
LoadControlsFromFile()
LoadControlsFromString()
LoadGWENFile()
LoadGWENString()
LoadTGAImage()
LocalCursorPos()
LocalToScreen()
MoveToAfter()
NewAnimation()
NewObject()
NewObjectCallback()
OpenURL()
ParentToHUD()
Paste()
PositionLabel()
Prepare()
Queue()
RebuildSpawnIcon()
RebuildSpawnIconEx()
Refresh()
Remove()
ResetAllFades()
RunJavascript()
SaveUndoState()
ScreenToLocal()
SelectAll()
SelectAllOnFocus()
SelectAllText()
SelectNone()
SetAllowNonAsciiCharacters()
SetAnimationEnabled()
SetDrawOnTop()
SetFocusTopLevel()
SetHeight()
SetKeyBoardInputEnabled()
SetMinimumSize()
SetOpenLinksExternally()
SetPlayer()
SetRenderInScreenshots()
SetSelectable()
SetSelected()
SetSpawnIcon()
SetSteamID()
SetTabPosition()
SetTerm()
SetTextInset()
SetTextSelectionColors()
SetToFullHeight()
SetTooltip()
SetTooltipDelay()
SetTooltipPanel()
SetTooltipPanelOverride()
SetUnderlineFont()
SetURL()
SetVerticalScrollbarEnabled()
SetWide()
SetWidth()
SetWorldClicker()
SetX()
SetY()
SetZPos()
SizeTo()
SlideDown()
SlideUp()
Stop()
StopLoading()
ToggleSelection()
Undo()
UnselectAll()
```

--------------------------------

### GWEN UI Utility and Control Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517161

Miscellaneous utility functions for GWEN, including loading controls, executing code, managing focus, and interacting with the browser.

```Lua
Exec()
Find()
GetClassName()
GetHTMLMaterial()
GetDockMargin()
GetDockPadding()
GetFont()
GetHTMLMaterial()
GetSkin()
GetTable()
GetTooltip()
GetTooltipDelay()
GetTooltipPanel()
GetValidReceiverSlot()
GetValue()
GoBack()
GoForward()
GoToHistoryOffset()
GotoTextEnd()
GotoTextStart()
GWEN_SetCheckboxText()
GWEN_SetControlName()
GWEN_SetDock()
GWEN_SetHorizontalAlign()
GWEN_SetMargin()
GWEN_SetMax()
GWEN_SetMin()
GWEN_SetPosition()
GWEN_SetSize()
GWEN_SetText()
Hide()
InvalidateLayout()
IsLoading()
IsMarkedForDeletion()
IsPopup()
IsSelectable()
IsSelected()
IsWorldClicker()
LerpPositions()
LoadControlsFromFile()
LoadControlsFromString()
LoadGWENFile()
LoadGWENString()
LoadTGAImage()
LocalCursorPos()
LocalToScreen()
MoveToAfter()
NewAnimation()
NewObject()
NewObjectCallback()
OpenURL()
ParentToHUD()
Paste()
PositionLabel()
Prepare()
Queue()
RebuildSpawnIcon()
RebuildSpawnIconEx()
Refresh()
Remove()
ResetAllFades()
RunJavascript()
SaveUndoState()
ScreenToLocal()
SelectAll()
SelectAllOnFocus()
SelectAllText()
SelectNone()
SetAllowNonAsciiCharacters()
SetAnimationEnabled()
SetDrawOnTop()
SetFocusTopLevel()
SetHeight()
SetKeyBoardInputEnabled()
SetMinimumSize()
SetOpenLinksExternally()
SetPlayer()
SetRenderInScreenshots()
SetSelectable()
SetSelected()
SetSpawnIcon()
SetSteamID()
SetTabPosition()
SetTerm()
SetTextInset()
SetTextSelectionColors()
SetToFullHeight()
SetTooltip()
SetTooltipDelay()
SetTooltipPanel()
SetTooltipPanelOverride()
SetUnderlineFont()
SetURL()
SetVerticalScrollbarEnabled()
SetWide()
SetWidth()
SetWorldClicker()
SetX()
SetY()
SetZPos()
SizeTo()
SlideDown()
SlideUp()
Stop()
StopLoading()
ToggleSelection()
Undo()
UnselectAll()
```

--------------------------------

### GWEN API

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Provides functions for creating and managing GWEN UI elements, including borders and textures.

```APIDOC
## CreateTextureBorder

### Description
Creates a textured border.

### Method
N/A

### Endpoint
N/A

## CreateTextureCentered

### Description
Creates a centered texture.

### Method
N/A

### Endpoint
N/A

## CreateTextureNormal

### Description
Creates a normal texture.

### Method
N/A

### Endpoint
N/A

## TextureColor

### Description
Sets the color of a texture.

### Method
N/A

### Endpoint
N/A
```

--------------------------------

### Math Module

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

Mathematical functions and easing equations.

```APIDOC
## Math Module

### Description
Mathematical functions and easing equations.

### Endpoints
- `math.ease.InBack(t)`
- `math.ease.InBounce(t)`
- `math.ease.InCirc(t)`
- `math.ease.InCubic(t)`
- `math.ease.InElastic(t)`
- `math.ease.InExpo(t)`
- `math.ease.InOutBack(t)`
- `math.ease.InOutBounce(t)`
- `math.ease.InOutCirc(t)`
- `math.ease.InOutCubic(t)`
- `math.ease.InOutElastic(t)`
- `math.ease.InOutExpo(t)`
- `math.ease.InOutQuad(t)`
- `math.ease.InOutQuart(t)`
- `math.ease.InOutQuint(t)`
- `math.ease.InOutSine(t)`
- `math.ease.InQuad(t)`
- `math.ease.InQuart(t)`
- `math.ease.InQuint(t)`
- `math.ease.InSine(t)`
- `math.ease.OutBack(t)`
- `math.ease.OutBounce(t)`
- `math.ease.OutCirc(t)`
- `math.ease.OutCubic(t)`
- `math.ease.OutElastic(t)`
- `math.ease.OutExpo(t)`
- `math.ease.OutQuad(t)`
- `math.ease.OutQuart(t)`
- `math.ease.OutQuint(t)`
- `math.ease.OutSine(t)`
- `math.huge`
- `math.pi`
- `math.tau`
- `math.abs(x)`
- `math.acos(x)`
- `math.AngleDifference(a1, a2)`
- `math.Approach(val, target, delta)`
- `math.ApproachAngle(val, target, delta)`
- `math.asin(x)`
- `math.atan(x)`
- `math.atan2(y, x)`
- `math.BinToInt(str)`
- `math.BSplinePoint(p1, p2, p3, p4, t)`
- `math.calcBSplineN(points, n)`
- `math.ceil(x)`
- `math.CHSpline(points, t)`
- `math.Clamp(value, min, max)`
- `math.cos(x)`
- `math.cosh(x)`
- `math.CubicBezier(p1, p2, p3, p4, t)`
- `math.deg(rad)`
- `math.Dist(x1, y1, x2, y2)`
- `math.Distance(vec1, vec2)`
- `math.DistanceSqr(vec1, vec2)`
- `math.EaseInOut(t, easeType)`
- `math.exp(x)`
- `math.Factorial(n)`
- `math.floor(x)`
- `math.fmod(x, y)`
- `math.frexp(x)`
- `math.IntToBin(num)`
- `math.IsNearlyEqual(a, b, tolerance)`
- `math.ldexp(mant, exp)`
- `math.log(x, base)`
- `math.log10(x)`
- `math.max(a, b)`
- `math.min(a, b)`
- `math.mod(x, y)`
- `math.modf(x)`
- `math.NormalizeAngle(angle)`
- `math.pow(base, exp)`
- `math.QuadraticBezier(p1, p2, p3, t)`
- `math.rad(deg)`
- `math.Rand(min, max)`
- `math.random(n)`
- `math.randomseed(seed)`
- `math.Remap(value, low1, high1, low2, high2)`
- `math.Round(x)`
- `math.sin(x)`
- `math.sinh(x)`
- `math.SnapTo(value, step)`
- `math.sqrt(x)`
- `math.tan(x)`
- `math.tanh(x)`
- `math.TimeFraction(startTime, endTime)`
- `math.Truncate(x)`
```

--------------------------------

### Rendering and Materials in Garry's Mod

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

This section delves into rendering techniques, custom shaders, material parameters, and various render references for graphics manipulation in Garry's Mod.

```lua
-- Custom Shaders
-- Writing and applying custom shaders for unique visual effects.

-- Material Parameters
-- Modifying properties of materials used in the game.

-- Render Reference - Beams
-- Information on rendering beam effects.

-- Render Reference - Render Targets
-- Usage of render targets for off-screen rendering.

-- Render Reference - Stencils
-- Utilizing stencil buffers for advanced rendering techniques.
```

--------------------------------

### GWEN UI Utility and Control Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A513972

Miscellaneous utility functions for GWEN, including loading controls, executing code, managing focus, and interacting with the browser.

```Lua
Exec()
Find()
GetClassName()
GetHTMLMaterial()
GetDockMargin()
GetDockPadding()
GetFont()
GetHTMLMaterial()
GetSkin()
GetTable()
GetTooltip()
GetTooltipDelay()
GetTooltipPanel()
GetValidReceiverSlot()
GetValue()
GoBack()
GoForward()
GoToHistoryOffset()
GotoTextEnd()
GotoTextStart()
GWEN_SetCheckboxText()
GWEN_SetControlName()
GWEN_SetDock()
GWEN_SetHorizontalAlign()
GWEN_SetMargin()
GWEN_SetMax()
GWEN_SetMin()
GWEN_SetPosition()
GWEN_SetSize()
GWEN_SetText()
Hide()
InvalidateLayout()
IsLoading()
IsMarkedForDeletion()
IsPopup()
IsSelectable()
IsSelected()
IsWorldClicker()
LerpPositions()
LoadControlsFromFile()
LoadControlsFromString()
LoadGWENFile()
LoadGWENString()
LoadTGAImage()
LocalCursorPos()
LocalToScreen()
MoveToAfter()
NewAnimation()
NewObject()
NewObjectCallback()
OpenURL()
ParentToHUD()
Paste()
PositionLabel()
Prepare()
Queue()
RebuildSpawnIcon()
RebuildSpawnIconEx()
Refresh()
Remove()
ResetAllFades()
RunJavascript()
SaveUndoState()
ScreenToLocal()
SelectAll()
SelectAllOnFocus()
SelectAllText()
SelectNone()
SetAllowNonAsciiCharacters()
SetAnimationEnabled()
SetDrawOnTop()
SetFocusTopLevel()
SetHeight()
SetKeyBoardInputEnabled()
SetMinimumSize()
SetOpenLinksExternally()
SetPlayer()
SetRenderInScreenshots()
SetSelectable()
SetSelected()
SetSpawnIcon()
SetSteamID()
SetTabPosition()
SetTerm()
SetTextInset()
SetTextSelectionColors()
SetToFullHeight()
SetTooltip()
SetTooltipDelay()
SetTooltipPanel()
SetTooltipPanelOverride()
SetUnderlineFont()
SetURL()
SetVerticalScrollbarEnabled()
SetWide()
SetWidth()
SetWorldClicker()
SetX()
SetY()
SetZPos()
SizeTo()
SlideDown()
SlideUp()
Stop()
StopLoading()
ToggleSelection()
Undo()
UnselectAll()
```

--------------------------------

### Entity Creation in Garry's Mod

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

This section guides users through the process of creating custom entities in Garry's Mod, covering entity fields, scripted entities, and specific tutorials like the chair throwing gun.

```lua
-- Creating Custom Entities/Entity
-- The fundamental process of defining and registering new entity types.

-- Custom Entity Fields
-- How to add and manage custom data fields for entities.

-- Scripted Entities
-- Creating entities using Lua scripts.

-- Fake Scripted Entity Creation
-- Techniques for creating entities that mimic scripted behavior without full implementation.

-- Tutorials - Chair Throwing Gun
-- A specific example demonstrating the creation of a functional scripted entity.
```

--------------------------------

### ImageCheckBox State Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Functions for getting and setting the checked state and material of an ImageCheckBox.

```Lua
GetChecked
Set
SetChecked
SetMaterial
```

--------------------------------

### Workshop File Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517283

Utilities for interacting with Garry's Mod Workshop files, including fetching subscribed items, publishing content, and retrieving user information.

```Lua
-- Example: Fetching subscribed workshop items
WorkshopFileBase.FetchSubscribed()

-- Example: Publishing a workshop file (requires more context and parameters)
-- WorkshopFileBase.Publish(filePath, title, description, tags)
```

--------------------------------

### GMod Lua: Get Tool Menu from Spawnmenu

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Retrieves the menu structure and options for

--------------------------------

### Workshop File Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519166

Utilities for interacting with Garry's Mod Workshop files, including fetching subscribed items, publishing content, and retrieving user information.

```Lua
-- Example: Fetching subscribed workshop items
WorkshopFileBase.FetchSubscribed()

-- Example: Publishing a workshop file (requires more context and parameters)
-- WorkshopFileBase.Publish(filePath, title, description, tags)
```

--------------------------------

### Menu Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A528523

Handles frame recording for menus.

```APIDOC
## Menu Functions

### Description
Provides functionality for recording frames within menus, likely for debugging or performance analysis.

### Endpoints
- `RecordFrame`
```

--------------------------------

### GMod Entity: GetCallbacks

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Gets a list of all registered callbacks for the entity. Returns a table.

```Lua
Entity:GetCallbacks()
```

--------------------------------

### Workshop File Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A552474

Utilities for interacting with Garry's Mod Workshop files, including fetching subscribed items, publishing content, and retrieving user information.

```Lua
-- Example: Fetching subscribed workshop items
WorkshopFileBase.FetchSubscribed()

-- Example: Publishing a workshop file (requires more context and parameters)
-- WorkshopFileBase.Publish(filePath, title, description, tags)
```

--------------------------------

### GMod Entity: GetBonePosition

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Gets the world-space position of a specific bone. Returns a vector.

```Lua
Entity:GetBonePosition(boneName)
```

--------------------------------

### GWEN UI Utility and Control Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519166

Miscellaneous utility functions for GWEN, including loading controls, executing code, managing focus, and interacting with the browser.

```Lua
Exec()
Find()
GetClassName()
GetHTMLMaterial()
GetDockMargin()
GetDockPadding()
GetFont()
GetHTMLMaterial()
GetSkin()
GetTable()
GetTooltip()
GetTooltipDelay()
GetTooltipPanel()
GetValidReceiverSlot()
GetValue()
GoBack()
GoForward()
GoToHistoryOffset()
GotoTextEnd()
GotoTextStart()
GWEN_SetCheckboxText()
GWEN_SetControlName()
GWEN_SetDock()
GWEN_SetHorizontalAlign()
GWEN_SetMargin()
GWEN_SetMax()
GWEN_SetMin()
GWEN_SetPosition()
GWEN_SetSize()
GWEN_SetText()
Hide()
InvalidateLayout()
IsLoading()
IsMarkedForDeletion()
IsPopup()
IsSelectable()
IsSelected()
IsWorldClicker()
LerpPositions()
LoadControlsFromFile()
LoadControlsFromString()
LoadGWENFile()
LoadGWENString()
LoadTGAImage()
LocalCursorPos()
LocalToScreen()
MoveToAfter()
NewAnimation()
NewObject()
NewObjectCallback()
OpenURL()
ParentToHUD()
Paste()
PositionLabel()
Prepare()
Queue()
RebuildSpawnIcon()
RebuildSpawnIconEx()
Refresh()
Remove()
ResetAllFades()
RunJavascript()
SaveUndoState()
ScreenToLocal()
SelectAll()
SelectAllOnFocus()
SelectAllText()
SelectNone()
SetAllowNonAsciiCharacters()
SetAnimationEnabled()
SetDrawOnTop()
SetFocusTopLevel()
SetHeight()
SetKeyBoardInputEnabled()
SetMinimumSize()
SetOpenLinksExternally()
SetPlayer()
SetRenderInScreenshots()
SetSelectable()
SetSelected()
SetSpawnIcon()
SetSteamID()
SetTabPosition()
SetTerm()
SetTextInset()
SetTextSelectionColors()
SetToFullHeight()
SetTooltip()
SetTooltipDelay()
SetTooltipPanel()
SetTooltipPanelOverride()
SetUnderlineFont()
SetURL()
SetVerticalScrollbarEnabled()
SetWide()
SetWidth()
SetWorldClicker()
SetX()
SetY()
SetZPos()
SizeTo()
SlideDown()
SlideUp()
Stop()
StopLoading()
ToggleSelection()
Undo()
UnselectAll()
```

--------------------------------

### GMod Entity: GetBoneName

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Gets the name of a bone by its index. Used for referencing bones.

```Lua
Entity:GetBoneName(boneIndex)
```

--------------------------------

### GMod Entity: GetBodygroupName

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Gets the name of a bodygroup by its index. Used for identifying bodygroups.

```Lua
Entity:GetBodygroupName(bodygroupIndex)
```

--------------------------------

### GWEN UI Utility and Control Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A554509

Miscellaneous utility functions for GWEN, including loading controls, executing code, managing focus, and interacting with the browser.

```Lua
Exec()
Find()
GetClassName()
GetHTMLMaterial()
GetDockMargin()
GetDockPadding()
GetFont()
GetHTMLMaterial()
GetSkin()
GetTable()
GetTooltip()
GetTooltipDelay()
GetTooltipPanel()
GetValidReceiverSlot()
GetValue()
GoBack()
GoForward()
GoToHistoryOffset()
GotoTextEnd()
GotoTextStart()
GWEN_SetCheckboxText()
GWEN_SetControlName()
GWEN_SetDock()
GWEN_SetHorizontalAlign()
GWEN_SetMargin()
GWEN_SetMax()
GWEN_SetMin()
GWEN_SetPosition()
GWEN_SetSize()
GWEN_SetText()
Hide()
InvalidateLayout()
IsLoading()
IsMarkedForDeletion()
IsPopup()
IsSelectable()
IsSelected()
IsWorldClicker()
LerpPositions()
LoadControlsFromFile()
LoadControlsFromString()
LoadGWENFile()
LoadGWENString()
LoadTGAImage()
LocalCursorPos()
LocalToScreen()
MoveToAfter()
NewAnimation()
NewObject()
NewObjectCallback()
OpenURL()
ParentToHUD()
Paste()
PositionLabel()
Prepare()
Queue()
RebuildSpawnIcon()
RebuildSpawnIconEx()
Refresh()
Remove()
ResetAllFades()
RunJavascript()
SaveUndoState()
ScreenToLocal()
SelectAll()
SelectAllOnFocus()
SelectAllText()
SelectNone()
SetAllowNonAsciiCharacters()
SetAnimationEnabled()
SetDrawOnTop()
SetFocusTopLevel()
SetHeight()
SetKeyBoardInputEnabled()
SetMinimumSize()
SetOpenLinksExternally()
SetPlayer()
SetRenderInScreenshots()
SetSelectable()
SetSelected()
SetSpawnIcon()
SetSteamID()
SetTabPosition()
SetTerm()
SetTextInset()
SetTextSelectionColors()
SetToFullHeight()
SetTooltip()
SetTooltipDelay()
SetTooltipPanel()
SetTooltipPanelOverride()
SetUnderlineFont()
SetURL()
SetVerticalScrollbarEnabled()
SetWide()
SetWidth()
SetWorldClicker()
SetX()
SetY()
SetZPos()
SizeTo()
SlideDown()
SlideUp()
Stop()
StopLoading()
ToggleSelection()
Undo()
UnselectAll()
```

--------------------------------

### Get UI Collapsible Category Start Height

Source: https://wiki.facepunch.com/gmod/ProjectedTexture%3AGetTargetEntity~history

Retrieves the starting height value configured for a collapsible category.

```lua
function GetStartHeight()
  -- Returns the initial height of the category
end
```

--------------------------------

### Garry's Mod Addon Preset Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A552474

Functions for creating, deleting, loading, and saving addon presets in Garry's Mod.

```Lua
CreateNewAddonPreset( name )
DeleteAddonPreset( name )
ListAddonPresets()
LoadAddonPresets( filename )
SaveAddonPresets( filename )
```

--------------------------------

### Garry's Mod File and Download Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A513972

Functions for managing downloaded files, checking file details, and retrieving lists of downloadable content in Garry's Mod.

```Lua
GetDefaultLoadingHTML()
GetDemoFileDetails( filename )
GetDownloadables()
GetSaveFileDetails( filename )
NumDownloadables()
```

--------------------------------

### CEffectData Get Start Position

Source: https://wiki.facepunch.com/gmod/gmod

Retrieves the starting position of a projectile or effect.

```Lua
CEffectData:GetStart()
```

--------------------------------

### Workshop File Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517162

Utilities for interacting with Garry's Mod Workshop files, including fetching subscribed items, publishing content, and retrieving user information.

```Lua
-- Example: Fetching subscribed workshop items
WorkshopFileBase.FetchSubscribed()

-- Example: Publishing a workshop file (requires more context and parameters)
-- WorkshopFileBase.Publish(filePath, title, description, tags)
```

--------------------------------

### Garry's Mod File and Download Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

Functions for managing downloaded files, checking file details, and retrieving lists of downloadable content in Garry's Mod.

```Lua
GetDefaultLoadingHTML()
GetDemoFileDetails( filename )
GetDownloadables()
GetSaveFileDetails( filename )
NumDownloadables()
```

--------------------------------

### PathFollower: GetStart

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A528523

Retrieves the starting position of the path.

```lua
function PathFollower:GetStart( )
end
```

--------------------------------

### Presets Module

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A552474

Functions for managing presets.

```APIDOC
## presets.Add

### Description
Adds a preset.

### Method
N/A

### Endpoint
N/A

## presets.BadNameAlert

### Description
Displays an alert for a bad preset name.

### Method
N/A

### Endpoint
N/A

## presets.Exists

### Description
Checks if a preset exists.

### Method
N/A

### Endpoint
N/A

## presets.GetTable

### Description
Retrieves the data for a preset.

### Method
N/A

### Endpoint
N/A

## presets.OverwritePresetPrompt

### Description
Prompts to overwrite an existing preset.

### Method
N/A

### Endpoint
N/A

## presets.Remove

### Description
Removes a preset.

### Method
N/A

### Endpoint
N/A

## presets.Rename

### Description
Renames a preset.

### Method
N/A

### Endpoint
N/A
```

--------------------------------

### GMod Entity: GetBrushPlaneCount

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Gets the number of brush planes associated with the entity. Returns an integer.

```Lua
Entity:GetBrushPlaneCount()
```

--------------------------------

### GWEN UI Utility and Control Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517162

Miscellaneous utility functions for GWEN, including loading controls, executing code, managing focus, and interacting with the browser.

```Lua
Exec()
Find()
GetClassName()
GetHTMLMaterial()
GetDockMargin()
GetDockPadding()
GetFont()
GetHTMLMaterial()
GetSkin()
GetTable()
GetTooltip()
GetTooltipDelay()
GetTooltipPanel()
GetValidReceiverSlot()
GetValue()
GoBack()
GoForward()
GoToHistoryOffset()
GotoTextEnd()
GotoTextStart()
GWEN_SetCheckboxText()
GWEN_SetControlName()
GWEN_SetDock()
GWEN_SetHorizontalAlign()
GWEN_SetMargin()
GWEN_SetMax()
GWEN_SetMin()
GWEN_SetPosition()
GWEN_SetSize()
GWEN_SetText()
Hide()
InvalidateLayout()
IsLoading()
IsMarkedForDeletion()
IsPopup()
IsSelectable()
IsSelected()
IsWorldClicker()
LerpPositions()
LoadControlsFromFile()
LoadControlsFromString()
LoadGWENFile()
LoadGWENString()
LoadTGAImage()
LocalCursorPos()
LocalToScreen()
MoveToAfter()
NewAnimation()
NewObject()
NewObjectCallback()
OpenURL()
ParentToHUD()
Paste()
PositionLabel()
Prepare()
Queue()
RebuildSpawnIcon()
RebuildSpawnIconEx()
Refresh()
Remove()
ResetAllFades()
RunJavascript()
SaveUndoState()
ScreenToLocal()
SelectAll()
SelectAllOnFocus()
SelectAllText()
SelectNone()
SetAllowNonAsciiCharacters()
SetAnimationEnabled()
SetDrawOnTop()
SetFocusTopLevel()
SetHeight()
SetKeyBoardInputEnabled()
SetMinimumSize()
SetOpenLinksExternally()
SetPlayer()
SetRenderInScreenshots()
SetSelectable()
SetSelected()
SetSpawnIcon()
SetSteamID()
SetTabPosition()
SetTerm()
SetTextInset()
SetTextSelectionColors()
SetToFullHeight()
SetTooltip()
SetTooltipDelay()
SetTooltipPanel()
SetTooltipPanelOverride()
SetUnderlineFont()
SetURL()
SetVerticalScrollbarEnabled()
SetWide()
SetWidth()
SetWorldClicker()
SetX()
SetY()
SetZPos()
SizeTo()
SlideDown()
SlideUp()
Stop()
StopLoading()
ToggleSelection()
Undo()
UnselectAll()
```

--------------------------------

### HTTP Module

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

Functions for making HTTP requests.

```APIDOC
## HTTP Module

### Description
Functions for making HTTP requests.

### Endpoints
- `http.Fetch(url)`
- `http.Post(url, data)`
```

--------------------------------

### Presets API

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A528523

Functions for managing game presets.

```APIDOC
## Presets API

### Description
Manages game presets, allowing for adding, removing, renaming, checking existence, and retrieving preset data.

### Endpoints
- **presets.Add**: Adds a new preset.
- **presets.BadNameAlert**: Displays an alert for an invalid preset name.
- **presets.Exists**: Checks if a preset exists.
- **presets.GetTable**: Retrieves the data for a specific preset.
- **presets.OverwritePresetPrompt**: Prompts the user to overwrite an existing preset.
- **presets.Remove**: Removes a preset.
- **presets.Rename**: Renames an existing preset.
```

--------------------------------

### GMod Entity: GetBrushPlane

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Gets a specific brush plane of the entity. Used for brush-based entities.

```Lua
Entity:GetBrushPlane(planeIndex)
```

--------------------------------

### Garry's Mod - Developer Reference: Prop Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

Reference for functions related to spawning and managing props.

```lua
-- AddPropsOfParent
-- Adds props that are children of a specified parent entity.
```

--------------------------------

### Complete UI Example (Lua)

Source: https://wiki.facepunch.com/gmod/Introduction_To_Using_Derma~edit

Combines the creation of a base panel, a label, and a button with its click handler into a single script. This provides a functional example of a simple VGUI window with a close button.

```lua
-- Any functions explained in previous examples will not be commented for clarity
local myBasePanel = vgui.Create( "DPanel" )
myBasePanel:SetSize( 300, 150 )
myBasePanel:Center()
myBasePanel:SetPaintBackground( true )
myBasePanel:SetBackgroundColor( Color( 0, 0, 255, 255 ) )
myBasePanel:MakePopup()

local myTitleLabel = vgui.Create( "DLabel", myBasePanel )
myTitleLabel:SetText( "My Awesome Panel" )
myTitleLabel:SetPos( 10, 10 )
myTitleLabel:SizeToContents()
myTitleLabel:SetTextColor( color_white )

local myCloseButton = vgui.Create( "DButton", myBasePanel )
myCloseButton:SetText( "Close Me" )
myCloseButton:SetSize( 100, 30 )
local panelW, panelH = myBasePanel:GetSize()
myCloseButton:SetPos( panelW - 110, panelH - 40 )

myCloseButton.DoClick = function( theButton )
    print( "Close button clicked!" )
    myBasePanel:Remove()
end

```

--------------------------------

### GMod Entity: GetBloodColor

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Gets the blood color of the entity, if applicable. Returns a color value.

```Lua
Entity:GetBloodColor()
```

--------------------------------

### GMod Documentation Categories

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

A categorized list of documentation topics for GMod, covering various aspects of the game's development and functionality.

```lua
2D Rendering Functions
2D Rendering Hooks
3D Rendering Functions
3D Rendering Hooks
Base HUD Element List
Blocked ConCommands
Common Sounds
Common Weapon Models
CS:S Kill Icons
Cursors
Default Ammo Types
Default Effects
Default Fonts
Default Lists
Default Palette
DSP Presets
Entity Callbacks
File Search Paths
Flag Icon List
Global States
Gradients
Half-Life 2 Sounds List
Hint Class List
Lua Hooks Order
Material Flags
Post-Processing Materials
Render Hook Order
Shaders
Silkicons
VGUI and Derma Elements List
```

--------------------------------

### GMod Entity: GetAnimTimeInterval

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Gets the time interval for the current animation sequence. Returns a float.

```Lua
Entity:GetAnimTimeInterval()
```

--------------------------------

### GMod Entity: GetAngles

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Gets the current world-space angles of the entity. Returns a QAngles object.

```Lua
Entity:GetAngles()
```

--------------------------------

### Workshop File Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519490

Utilities for interacting with Garry's Mod Workshop files, including fetching subscribed items, publishing content, and retrieving user information.

```Lua
-- Example: Fetching subscribed workshop items
WorkshopFileBase.FetchSubscribed()

-- Example: Publishing a workshop file (requires more context and parameters)
-- WorkshopFileBase.Publish(filePath, title, description, tags)
```

--------------------------------

### Package Module

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A552474

Functions for package management.

```APIDOC
## package.loaded

### Description
Returns a table of loaded packages.

### Method
N/A

### Endpoint
N/A

## package.seeall

### Description
Makes all packages visible.

### Method
N/A

### Endpoint
N/A
```

--------------------------------

### GMod Entity: GetAbsVelocity

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Gets the absolute velocity of the entity in world space. Returns a vector.

```Lua
Entity:GetAbsVelocity()
```

--------------------------------

### GUI API

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Provides functions for interacting with the game's graphical user interface, including managing UI visibility, handling input events, and opening web pages.

```APIDOC
## ActivateGameUI

### Description
Activates the game's user interface.

### Method
N/A

### Endpoint
N/A

## AddCaption

### Description
Adds a caption to the game UI.

### Method
N/A

### Endpoint
N/A

## EnableScreenClicker

### Description
Enables or disables the screen clicker.

### Method
N/A

### Endpoint
N/A

## HideGameUI

### Description
Hides the game's user interface.

### Method
N/A

### Endpoint
N/A

## InternalCursorMoved

### Description
Handles internal cursor movement events.

### Method
N/A

### Endpoint
N/A

## InternalKeyCodePressed

### Description
Handles internal key code pressed events.

### Method
N/A

### Endpoint
N/A

## InternalKeyCodeReleased

### Description
Handles internal key code released events.

### Method
N/A

### Endpoint
N/A

## InternalKeyCodeTyped

### Description
Handles internal key code typed events.

### Method
N/A

### Endpoint
N/A

## InternalKeyTyped

### Description
Handles internal key typed events.

### Method
N/A

### Endpoint
N/A

## InternalMouseDoublePressed

### Description
Handles internal mouse double pressed events.

### Method
N/A

### Endpoint
N/A

## InternalMousePressed

### Description
Handles internal mouse pressed events.

### Method
N/A

### Endpoint
N/A

## InternalMouseReleased

### Description
Handles internal mouse released events.

### Method
N/A

### Endpoint
N/A

## InternalMouseWheeled

### Description
Handles internal mouse wheeled events.

### Method
N/A

### Endpoint
N/A

## IsConsoleVisible

### Description
Checks if the console is visible.

### Method
N/A

### Endpoint
N/A

## IsGameUIVisible

### Description
Checks if the game UI is visible.

### Method
N/A

### Endpoint
N/A

## MousePos

### Description
Gets the current mouse position.

### Method
N/A

### Endpoint
N/A

## MouseX

### Description
Gets the current mouse X coordinate.

### Method
N/A

### Endpoint
N/A

## MouseY

### Description
Gets the current mouse Y coordinate.

### Method
N/A

### Endpoint
N/A

## OpenURL

### Description
Opens a URL in the default web browser.

### Method
N/A

### Endpoint
N/A

## ScreenToVector

### Description
Converts a screen position to a world vector.

### Method
N/A

### Endpoint
N/A

## SetMousePos

### Description
Sets the mouse position.

### Method
N/A

### Endpoint
N/A

## ShowConsole

### Description
Shows the game console.

### Method
N/A

### Endpoint
N/A
```

--------------------------------

### List Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A528523

Functions for manipulating lists, including adding, checking for, getting, and removing entries.

```APIDOC
## List Functions

### Description
Functions for managing lists, allowing the addition, retrieval, modification, and removal of list entries, as well as checking for their existence.

### Endpoints
- `Add`
- `Contains`
- `Get`
- `GetEntry`
- `GetForEdit`
- `GetTable`
- `HasEntry`
- `RemoveEntry`
- `Set`
```

--------------------------------

### Complete DPanel Creation and Customization Example

Source: https://wiki.facepunch.com/gmod/Introduction_To_Using_Derma~edit

A comprehensive example combining panel creation, size and position adjustment, background painting, color setting, and visibility control. This showcases a practical application of the discussed Derma functions.

```lua
-- Create the DPanel
local myFirstPanel = vgui.Create( "DPanel" )

-- Set its size (Width: 200px, Height: 100px)
myFirstPanel:SetSize( 200, 100 )

-- Set its position (X: 300px from left, Y: 200px from top)
-- (Trying slightly different coords for visibility)
myFirstPanel:SetPos( 300, 200 )

-- Make it paint its background
myFirstPanel:SetPaintBackground( true )

-- Set the background color to blue (R=0, G=0, B=255, Alpha=255)
myFirstPanel:SetBackgroundColor( Color( 0, 0, 255, 255 ) )

-- Make sure it's visible (usually is by default if not parented to hidden)
myFirstPanel:SetVisible( true )
```

--------------------------------

### Garry's Mod Addon Preset Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A561175

Functions for creating, deleting, loading, and saving addon presets in Garry's Mod.

```Lua
CreateNewAddonPreset( name )
DeleteAddonPreset( name )
ListAddonPresets()
LoadAddonPresets( filename )
SaveAddonPresets( filename )
```

--------------------------------

### Weapon Capabilities Retrieval

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519490

Function to get the capabilities of a weapon.

```Lua
GetCapabilities
```

--------------------------------

### List Module

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

Functions for managing lists.

```APIDOC
## List Module

### Description
Functions for managing lists.

### Endpoints
- `list.Add(listName, value)`
- `list.Contains(listName, value)`
- `list.Get(listName)`
- `list.GetEntry(listName, index)`
- `list.GetForEdit(listName)`
- `list.GetTable(listName)`
- `list.HasEntry(listName, value)`
- `list.RemoveEntry(listName, index)`
- `list.Set(listName, index, value)`
```

--------------------------------

### Start and Receive API

Source: https://wiki.facepunch.com/gmod/GM%3APlayerSpawn~history

Functions related to starting processes and receiving data.

```APIDOC
## Start and Receive API

### Description
Functions related to initiating processes and handling incoming data.

### Functions

- **Start**: `Start` initiates a process or operation.
- **Receive**: `Receive` handles the reception of data.
```

--------------------------------

### Get CEffectData Start

Source: https://wiki.facepunch.com/gmod/Panel%3ASetName~edit

Retrieves the start vector from a CEffectData object.

```lua
effectData:GetStart()
--[[ 
  Retrieves the start vector from a CEffectData object.
]]
```

--------------------------------

### Get CEffectData Start Position

Source: https://wiki.facepunch.com/gmod/Structures/SunInfo~edit

Retrieves the starting position of a projectile or effect from CEffectData.

```lua
CEffectData:GetStart()
-- Returns: Vector
```

--------------------------------

### Garry's Mod Addon Preset Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A554509

Functions for creating, deleting, loading, and saving addon presets in Garry's Mod.

```Lua
CreateNewAddonPreset( name )
DeleteAddonPreset( name )
ListAddonPresets()
LoadAddonPresets( filename )
SaveAddonPresets( filename )
```

--------------------------------

### Workshop File Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A554509

Utilities for interacting with Garry's Mod Workshop files, including fetching subscribed items, publishing content, and retrieving user information.

```Lua
-- Example: Fetching subscribed workshop items
WorkshopFileBase.FetchSubscribed()

-- Example: Publishing a workshop file (requires more context and parameters)
-- WorkshopFileBase.Publish(filePath, title, description, tags)
```

--------------------------------

### CEffectData Get Start (Lua)

Source: https://wiki.facepunch.com/gmod/~user%3A722149

Retrieves the start position or vector associated with the CEffectData object. Used for effects with a defined start point.

```lua
CEffectData:GetStart( )
```

--------------------------------

### Garry's Mod Game UI and Navigation

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A561175

Functions for interacting with the game's UI, opening folders, and navigating URLs in Garry's Mod.

```Lua
GMOD_OpenURLNoOverlay( url )
GetHUDPanel( name )
GetLoadPanel()
GetOverlayPanel()
OpenFolder( path )
OpenURL( url )
RunGameUICommand( command, ... )
```

--------------------------------

### DKillIcon Methods

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519166

Simple methods for getting and setting the name of a DKillIcon.

```Lua
DKillIcon:GetName()
DKillIcon:SetName()
```

--------------------------------

### MatProxy Module

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

Functions for managing material proxies.

```APIDOC
## MatProxy Module

### Description
Functions for managing material proxies.

### Endpoints
- `matproxy.ActiveList()`
- `matproxy.ProxyList()`
- `matproxy.Add(proxyName, materialName)`
- `matproxy.Call(materialName, ...)`
- `matproxy.Init()`
- `matproxy.ShouldOverrideProxy(materialName)`
```

--------------------------------

### DKillIcon Methods

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517283

Simple methods for getting and setting the name of a DKillIcon.

```Lua
DKillIcon:GetName()
DKillIcon:SetName()
```

--------------------------------

### Control Size to Contents with DSizeToContents

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Functions for setting and getting the X and Y dimensions of an element based on its content.

```Lua
DSizeToContents:GetSizeX()
DSizeToContents:GetSizeY()
DSizeToContents:SetSizeX(size)
DSizeToContents:SetSizeY(size)
```

--------------------------------

### Garry's Mod Addon Preset Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A513972

Functions for creating, deleting, loading, and saving addon presets in Garry's Mod.

```Lua
CreateNewAddonPreset( name )
DeleteAddonPreset( name )
ListAddonPresets()
LoadAddonPresets( filename )
SaveAddonPresets( filename )
```

--------------------------------

### Get Decimals for Float Property with DProperty_Float

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Retrieves the number of decimal places for a float property input.

```Lua
DProperty_Float:GetDecimals()
```

--------------------------------

### Garry's Mod Addon Preset Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

Functions for creating, deleting, loading, and saving addon presets in Garry's Mod.

```Lua
CreateNewAddonPreset( name )
DeleteAddonPreset( name )
ListAddonPresets()
LoadAddonPresets( filename )
SaveAddonPresets( filename )
```

--------------------------------

### Control Progress Bars with DProgress

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Functions for setting and getting the progress fraction of a progress bar element.

```Lua
DProgress:GetFraction()
DProgress:SetFraction(fraction)
```

--------------------------------

### DLabel Methods

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A552474

Extensive methods for DLabel, covering click events, text styling, color manipulation, and toggle functionality.

```Lua
DLabel:DoClick()
DLabel:DoDoubleClick()
DLabel:DoMiddleClick()
DLabel:DoRightClick()
DLabel:OnDepressed()
DLabel:OnReleased()
DLabel:OnToggled()
DLabel:DoClickInternal()
DLabel:DoDoubleClickInternal()
DLabel:GetAutoStretchVertical()
DLabel:GetBright()
DLabel:GetColor()
DLabel:GetDark()
DLabel:GetDisabled()
DLabel:GetDoubleClickingEnabled()
DLabel:GetDrawBackground()
DLabel:GetFont()
DLabel:GetHighlight()
DLabel:GetIsMenu()
DLabel:GetIsToggle()
DLabel:GetPaintBackground()
DLabel:GetTextColor()
DLabel:GetTextStyleColor()
DLabel:GetToggle()
DLabel:SetAutoStretchVertical()
DLabel:SetBright()
DLabel:SetColor()
DLabel:SetDark()
DLabel:SetDisabled()
DLabel:SetDoubleClickingEnabled()
DLabel:SetDrawBackground()
DLabel:SetFont()
DLabel:SetHighlight()
DLabel:SetIsMenu()
DLabel:SetIsToggle()
DLabel:SetPaintBackground()
DLabel:SetTextColor()
DLabel:SetTextStyleColor()
DLabel:SetToggle()
DLabel:Toggle()
DLabel:UpdateColours()
DLabel:UpdateFGColor()
```

--------------------------------

### GMod Lua: Get Sound Table

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Returns the internal table containing all registered sounds and their properties.

```lua
sound.GetTable()
```

--------------------------------

### GMod Lua: Get Scripted Entity Spawnable Status

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Checks if a scripted entity can be spawned in the game.

```lua
scripted_ents.GetSpawnable( className )
```

--------------------------------

### GMod Lua: Get List of Scripted Entities

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Returns a list of all registered scripted entity names.

```lua
scripted_ents.GetList()
```

--------------------------------

### Garry's Mod Addon Preset Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517161

Functions for creating, deleting, loading, and saving addon presets in Garry's Mod.

```Lua
CreateNewAddonPreset( name )
DeleteAddonPreset( name )
ListAddonPresets()
LoadAddonPresets( filename )
SaveAddonPresets( filename )
```

--------------------------------

### GMod Entity: GetCollisionBounds

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Gets the collision bounding box of the entity. Returns a min and max vector.

```Lua

```

--------------------------------

### GMod Lua: Get Search Results

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Retrieves search results from registered providers based on a query string.

```lua
search.GetResults( query )
```

--------------------------------

### DTab Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Functions for managing DTab elements, including getting and setting panels and properties, and tab activation.

```Lua
GetPanel
GetPropertySheet
GetTabHeight
IsActive
SetPanel
SetPropertySheet
Setup
```

--------------------------------

### GMod Entity: GetChildren

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Gets a list of all child entities of the current entity. Returns a table of entities.

```Lua
Entity:GetChildren()
```

--------------------------------

### Entity Initialization and Setup in GMod Lua

Source: https://wiki.facepunch.com/gmod/menu

Covers the initial setup and initialization process for entities, including copying and restoring their data.

```lua
-- Example: Initializing an entity
-- function ENT:Initialize()
--     self:SetModel("models/props_junk/popcan01a.mdl")
--     self:PhysicsInit(SOLID_VPHYSICS)
--     self:SetMoveType(MOVETYPE_VPHYSICS)
-- end

-- Example: Handling entity duplication
-- function ENT:OnDuplicated(originalEnt)
--     print("Entity duplicated from: " .. originalEnt:EntIndex())
-- end
```

--------------------------------

### GMod Entity: GetBrushSurfaces

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Gets all brush surfaces of the entity. Returns a table of brush surface data.

```Lua
Entity:GetBrushSurfaces()
```

--------------------------------

### Garry's Mod Game UI and Navigation

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A513972

Functions for interacting with the game's UI, opening folders, and navigating URLs in Garry's Mod.

```Lua
GMOD_OpenURLNoOverlay( url )
GetHUDPanel( name )
GetLoadPanel()
GetOverlayPanel()
OpenFolder( path )
OpenURL( url )
RunGameUICommand( command, ... )
```

--------------------------------

### Workshop File Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A561175

Utilities for interacting with Garry's Mod Workshop files, including fetching subscribed items, publishing content, and retrieving user information.

```Lua
-- Example: Fetching subscribed workshop items
WorkshopFileBase.FetchSubscribed()

-- Example: Publishing a workshop file (requires more context and parameters)
-- WorkshopFileBase.Publish(filePath, title, description, tags)
```

--------------------------------

### GMod Entity: GetBoneSurfaceProp

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Gets the surface property of a specific bone. Used for physics material interactions.

```Lua
Entity:GetBoneSurfaceProp(boneName)
```

--------------------------------

### GMod Entity: GetBoneCount

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Gets the total number of bones in the entity's skeleton. Returns an integer.

```Lua
Entity:GetBoneCount()
```

--------------------------------

### Garry's Mod Wiki - Player Guides

Source: https://wiki.facepunch.com/gmod/Tool%3AStartGhostEntity~history

This section provides guides for players, covering topics from addons and multiplayer to specific game modes and server hosting.

```APIDOC
## Garry's Mod Wiki - Player Guides

### Description
This section provides guides for players, covering topics from addons and multiplayer to specific game modes and server hosting.

### Topics Covered
* Addons (Addons, Addons Menu, Addons Usage)
* Gameplay (FAQ, Finding a Multiplayer Game, How To - Physics Gun (Physgun), Main Menu, Opening The Spawnmenu, Problems Menu, Quick Start, Spawning Props, The Context Menu, Using Tools)
* Specific Game Elements (Balloons, Axis, Remover)
* Game Modes (DarkRP, Murder, Prop Hunt, Sandbox, Trouble In Terrorist Town)
* Server Hosting (Downloading and Hosting a Dedicated Server, Downloading Game Content, Linux Dedicated Server Hosting, Loading Screen, Mounting Content, Server Operator Rules, Serving Content, Steam Game Server Accounts, Workshop for Dedicated Servers)
* Technical Aspects (Achievements, Command Line Parameters, ConVars In Garrysmod, Crash Reporting, Dev Branch, Finding Where Content Is From, Update Preview Changelog, Using The Kinect)
```

--------------------------------

### GMod Entity: GetAnimTime

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Gets the current playback time of the entity's animation. Returns a float.

```Lua
Entity:GetAnimTime()
```

--------------------------------

### List API

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Provides functions for managing lists, including adding, getting, and removing entries.

```APIDOC
## Add

### Description
Adds an entry to the list.

### Method
N/A

### Endpoint
N/A

## Contains

### Description
Checks if the list contains an entry.

### Method
N/A

### Endpoint
N/A

## Get

### Description
Gets an entry from the list.

### Method
N/A

### Endpoint
N/A

## GetEntry

### Description
Gets an entry from the list by its index.

### Method
N/A

### Endpoint
N/A

## GetForEdit

### Description
Gets an entry from the list for editing.

### Method
N/A

### Endpoint
N/A

## GetTable

### Description
Gets the table representation of the list.

### Method
N/A

### Endpoint
N/A

## HasEntry

### Description
Checks if the list has an entry at a specific index.

### Method
N/A

### Endpoint
N/A

## RemoveEntry

### Description
Removes an entry from the list.

### Method
N/A

### Endpoint
N/A

## Set

### Description
Sets an entry in the list.

### Method
N/A

### Endpoint
N/A
```

--------------------------------

### GUI Module

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

Functions for interacting with the game's Graphical User Interface.

```APIDOC
## GUI Module

### Description
Functions for interacting with the game's Graphical User Interface.

### Endpoints
- `gui.ActivateGameUI()`
- `gui.AddCaption()`
- `gui.EnableScreenClicker()`
- `gui.HideGameUI()`
- `gui.InternalCursorMoved()`
- `gui.InternalKeyCodePressed()`
- `gui.InternalKeyCodeReleased()`
- `gui.InternalKeyCodeTyped()`
- `gui.InternalKeyTyped()`
- `gui.InternalMouseDoublePressed()`
- `gui.InternalMousePressed()`
- `gui.InternalMouseReleased()`
- `gui.InternalMouseWheeled()`
- `gui.IsConsoleVisible()`
- `gui.IsGameUIVisible()`
- `gui.MousePos()`
- `gui.MouseX()`
- `gui.MouseY()`
- `gui.OpenURL(url)`
- `gui.ScreenToVector(screenPos)`
- `gui.SetMousePos(x, y)`
- `gui.ShowConsole()`
```

--------------------------------

### GMod Entity: GetAnimCount

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Gets the number of animations available for the entity's model. Returns an integer.

```Lua
Entity:GetAnimCount()
```

--------------------------------

### GMod Entity: EyePos

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Gets the current eye position of the entity. Useful for AI or player-controlled entities.

```Lua
Entity:EyePos()
```

--------------------------------

### GMod Lua: Query Server List

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517161

Initiates a query to find available game servers based on specified criteria.

```lua
serverlist.Query( filter, callback )
```

--------------------------------

### GMod Entity: EyeAngles

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Gets the current eye angles of the entity. Useful for AI or player-controlled entities.

```Lua
Entity:EyeAngles()
```

--------------------------------

### Entity Lifecycle and Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519490

Functions for managing the lifecycle of entities, including spawning, removing, and respawning.

```lua
GibBreakClient()
GibBreakServer()
InitializeAsClientEntity()
InstallDataTable()
InvalidateBoneCache()
IsDormant()
IsInWorld()
IsLagCompensated()
IsMarkedForDeletion()
IsNextBot()
IsNPC()
IsPlayer()
IsRagdoll()
IsScripted()
IsSequenceFinished()
IsSolid()
IsValid()
IsValidLayer()
IsVehicle()
IsWeapon()
IsWidget()
IsWorld()
MakePhysicsObjectAShadow()
MarkShadowAsDirty()
PhysicsDestroy()
PhysicsFromMesh()
PhysicsInit()
PhysicsInitBox()
PhysicsInitConvex()
PhysicsInitMultiConvex()
PhysicsInitShadow()
PhysicsInitSphere()
PhysicsInitStatic()
PhysWake()
PlayScene()
PrecacheGibs()
RagdollSolve()
RagdollStopControlling()
RagdollUpdatePhysics()
Remove()
RemoveAllDecals()
RemoveAllGestures()
RemoveCallback()
RemoveCallOnRemove()
RemoveEffects()
RemoveEFlags()
RemoveFlags()
RemoveFromMotionController()
RemoveGesture()
RemoveInternalConstraint()
RemoveSolidFlags()
RemoveSpawnFlags()
ResetSequence()
ResetSequenceInfo()
Respawn()
RestartGesture()
RestoreNetworkVars()
SendViewModelMatchingSequence()
SetAbsVelocity()
SetAnimation()
SetAnimTime()
SetAttachment()
SetBloodColor()
SetBodygroup()
SetBodyGroups()
SetBoneController()
SetBoneMatrix()
SetBonePosition()
SetCollisionBounds()
SetCollisionBoundsWS()
SetCollisionGroup()
SetColor()
SetColor4Part()
SetCreator()
SetCustomCollisionCheck()
SetCycle()
SetDTAngle()
SetDTBool()
SetDTEntity()
SetDTFloat()
SetDTInt()
SetDTString()
SetDTVector()
SetElasticity()
SetEntity()
SetEyeTarget()
SetFlexScale()
SetFlexWeight()
SetFriction()
SetGravity()
SetGroundEntity()
SetHealth()
SetHitboxSet()
SetIK()
SetKeyValue()
SetLagCompensated()
SetLayerBlendIn()
SetLayerBlendOut()
SetLayerCycle()
SetLayerDuration()
SetLayerLooping()
SetLayerPlaybackRate()
SetLayerPriority()
SetLayerSequence()
SetLayerWeight()
SetLegacyTransform()
SetLightingOriginEntity()
SetLocalAngles()
SetLocalAngularVelocity()
SetLocalPos()
SetLocalVelocity()
SetLOD()
SetMaterial()
SetMaxHealth()
SetMaxYawSpeed()
SetModel()
SetModelName()
SetModelScale()
SetMoveCollide()
SetMoveParent()
SetMoveType()
SetName()
SetNetworkAngles()
SetNetworked2Angle()
SetNetworked2Bool()
SetNetworked2Entity()
SetNetworked2Float()
SetNetworked2Int()
SetNetworked2String()
SetNetworked2Var()
SetNetworked2VarProxy()
SetNetworked2Vector()
SetNetworkedAngle()
SetNetworkedBool()
SetNetworkedEntity()
SetNetworkedFloat()
SetNetworkedInt()
SetNetworkedNumber()
SetNetworkedString()
```

--------------------------------

### DKillIcon Methods

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A552474

Simple methods for getting and setting the name of a DKillIcon.

```Lua
DKillIcon:GetName()
DKillIcon:SetName()
```

--------------------------------

### Garry's Mod Addon Preset Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517162

Functions for creating, deleting, loading, and saving addon presets in Garry's Mod.

```Lua
CreateNewAddonPreset( name )
DeleteAddonPreset( name )
ListAddonPresets()
LoadAddonPresets( filename )
SaveAddonPresets( filename )
```

--------------------------------

### Initialization and Setup Functions

Source: https://wiki.facepunch.com/gmod/Player%3AIsWalking~edit

Functions related to starting processes and setting up game states.

```APIDOC
## Initialization and Setup Functions

### Description
Functions used to initiate processes or set up initial states within the game environment.

### Functions
- Start
```

--------------------------------

### Garry's Mod Lua script directories for autorun

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517162

These are the standard directory paths within the Garry's Mod installation where Lua scripts can be placed to be automatically executed. Scripts in 'autorun' load for both client and server, 'autorun/client' for client-only, and 'autorun/server' for server-only.

```bash
C:\\Program Files\\Steam\\steamapps\\common\\garrysmod\\garrysmod\\lua\\autorun
```

```bash
C:\\Program Files\\Steam\\steamapps\\common\\garrysmod\\garrysmod\\lua\\autorun\\client
```

```bash
C:\\Program Files\\Steam\\steamapps\\common\\garrysmod\\garrysmod\\lua\\autorun\\server
```

--------------------------------

### DKillIcon Methods

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A526509

Simple methods for getting and setting the name of a DKillIcon.

```Lua
DKillIcon:GetName()
DKillIcon:SetName()
```

--------------------------------

### Workshop File Operations

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A526509

Handles interactions with the Steam Workshop, including fetching subscribed items, publishing content, and retrieving user information related to workshop items.

```lua
-- Fetch Workshop File
WorkshopFileBase.Fetch("123456789") -- Attempts to download workshop file with ID "123456789"

-- Publish Workshop File
WorkshopFileBase.Publish("my_addon.zip") -- Publishes a local file to the workshop
```

--------------------------------

### Garry's Mod - Graphics and Visuals

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

This section covers advanced graphics topics such as custom shaders, material parameters, and detailed references for rendering components like beams and textures.

```lua
-- Custom Shaders
-- Creating unique visual effects through custom shader programming.

-- Material Parameters
-- Adjusting the properties of game materials.

-- Render Reference - Beams
-- Technical details on rendering beam effects.

-- Render Reference - Min/Mag Texture Filters
-- Explains texture filtering methods used in rendering.

-- Render Reference - Render Targets
-- Usage of render targets for off-screen rendering techniques.

-- Render Reference - Stencils
-- Utilizing stencil buffers for advanced rendering effects.
```

--------------------------------

### DKillIcon Methods

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A526509

Simple methods for getting and setting the name of a DKillIcon.

```Lua
DKillIcon:GetName()
DKillIcon:SetName()
```

--------------------------------

### Package Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519490

Functions related to package management, including checking loaded packages and viewing all available packages.

```lua
-- Package Functions
package.loaded()
package.seeall()
```

--------------------------------

### Garry's Mod Mapping Fundamentals

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

This covers essential mapping concepts for Garry's Mod, including map Lua, map testing, and resources for map creation.

```lua
-- Map Lua
-- Scripting specific to maps.

-- Map Testing
-- Procedures for testing custom maps.

-- Mapping Fundamentals
-- Core principles of map creation in Garry's Mod.
```

--------------------------------

### Derma Install ConVar Functions

Source: https://wiki.facepunch.com/gmod/NPC%3AGive~history

Installs ConVar-related functions for a Derma panel.

```Lua
Derma_Install_Convar_Functions( panel, convar )

```

--------------------------------

### Start and Initialization

Source: https://wiki.facepunch.com/gmod/Structures/PhysEnvPerformanceSettings~history

Functions related to starting processes and initializing game states.

```APIDOC
## Start and Initialization

### Description
Functions for initiating processes and managing the game's starting state.

### Functions
- **Start**
```

--------------------------------

### Get CEffectData Start Position

Source: https://wiki.facepunch.com/gmod/PhysObj%3ASetContents~edit

Retrieves the start position of the effect, if applicable.

```lua
CEffectData:GetStart()
-- Returns: Vector
```

--------------------------------

### Garry's Mod Game UI and Navigation

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A554509

Functions for interacting with the game's UI, opening folders, and navigating URLs in Garry's Mod.

```Lua
GMOD_OpenURLNoOverlay( url )
GetHUDPanel( name )
GetLoadPanel()
GetOverlayPanel()
OpenFolder( path )
OpenURL( url )
RunGameUICommand( command, ... )
```

--------------------------------

### Get CEfectData Start Position

Source: https://wiki.facepunch.com/gmod/Vehicle%3AGetWheelContactPoint~edit

Retrieves the start position vector from CEffectData.

```lua
CEffectData:GetStart( )
```

--------------------------------

### Package Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Functions related to Lua package management.

```APIDOC
## Package Functions

### Description
Provides access to information about loaded Lua packages and a way to see all available packages.

### Methods
- loaded
- seeall
```

--------------------------------

### GWEN UI Utility and Control Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Miscellaneous utility functions for GWEN, including loading controls, executing code, managing focus, and interacting with the browser.

```Lua
Exec()
Find()
GetClassName()
GetHTMLMaterial()
GetDockMargin()
GetDockPadding()
GetFont()
GetHTMLMaterial()
GetSkin()
GetTable()
GetTooltip()
GetTooltipDelay()
GetTooltipPanel()
GetValidReceiverSlot()
GetValue()
GoBack()
GoForward()
GoToHistoryOffset()
GotoTextEnd()
GotoTextStart()
GWEN_SetCheckboxText()
GWEN_SetControlName()
GWEN_SetDock()
GWEN_SetHorizontalAlign()
GWEN_SetMargin()
GWEN_SetMax()
GWEN_SetMin()
GWEN_SetPosition()
GWEN_SetSize()
GWEN_SetText()
Hide()
InvalidateLayout()
IsLoading()
IsMarkedForDeletion()
IsPopup()
IsSelectable()
IsSelected()
IsWorldClicker()
LerpPositions()
LoadControlsFromFile()
LoadControlsFromString()
LoadGWENFile()
LoadGWENString()
LoadTGAImage()
LocalCursorPos()
LocalToScreen()
MoveToAfter()
NewAnimation()
NewObject()
NewObjectCallback()
OpenURL()
ParentToHUD()
Paste()
PositionLabel()
Prepare()
Queue()
RebuildSpawnIcon()
RebuildSpawnIconEx()
Refresh()
Remove()
ResetAllFades()
RunJavascript()
SaveUndoState()
ScreenToLocal()
SelectAll()
SelectAllOnFocus()
SelectAllText()
SelectNone()
SetAllowNonAsciiCharacters()
SetAnimationEnabled()
SetDrawOnTop()
SetFocusTopLevel()
SetHeight()
SetKeyBoardInputEnabled()
SetMinimumSize()
SetOpenLinksExternally()
SetPlayer()
SetRenderInScreenshots()
SetSelectable()
SetSelected()
SetSpawnIcon()
SetSteamID()
SetTabPosition()
SetTerm()
SetTextInset()
SetTextSelectionColors()
SetToFullHeight()
SetTooltip()
SetTooltipDelay()
SetTooltipPanel()
SetTooltipPanelOverride()
SetUnderlineFont()
SetURL()
SetVerticalScrollbarEnabled()
SetWide()
SetWidth()
SetWorldClicker()
SetX()
SetY()
SetZPos()
SizeTo()
SlideDown()
SlideUp()
Stop()
StopLoading()
ToggleSelection()
Undo()
UnselectAll()
```

--------------------------------

### Get CEffectData Start Position

Source: https://wiki.facepunch.com/gmod/system~history

Retrieves the start position associated with the CEffectData object.

```Lua
CEffectData:GetStart() -> Vector
```

--------------------------------

### Project: /websites/wiki_facepunch_gmod

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A552474

This section details various modules and their functions within the Garry's Mod API.

```APIDOC
## Project: /websites/wiki_facepunch_gmod

### Description
This documentation covers various modules and functions available within the Garry's Mod API.

### Modules and Functions:

- **SaveMap**
- **ShouldSaveEntity**

- **gui**
  - ActivateGameUI
  - AddCaption
  - EnableScreenClicker
  - HideGameUI
  - InternalCursorMoved
  - InternalKeyCodePressed
  - InternalKeyCodeReleased
  - InternalKeyCodeTyped
  - InternalKeyTyped
  - InternalMouseDoublePressed
  - InternalMousePressed
  - InternalMouseReleased
  - InternalMouseWheeled
  - IsConsoleVisible
  - IsGameUIVisible
  - MousePos
  - MouseX
  - MouseY
  - OpenURL
  - ScreenToVector
  - SetMousePos
  - ShowConsole

- **GWEN**
  - CreateTextureBorder
  - CreateTextureCentered
  - CreateTextureNormal
  - TextureColor

- **halo**
  - Add
  - Render
  - RenderedEntity

- **hammer**
  - SendCommand

- **hook**
  - Add
  - Call
  - GetTable
  - Remove
  - Run

- **http**
  - Fetch
  - Post

- **input**
  - CheckKeyTrapping
  - GetAnalogValue
  - GetCursorPos
  - GetKeyCode
  - GetKeyName
  - IsButtonDown
  - IsControlDown
  - IsKeyDown
  - IsKeyTrapping
  - IsMouseDown
  - IsShiftDown
  - LookupBinding
  - LookupKeyBinding
  - SelectWeapon
  - SetCursorPos
  - StartKeyTrapping
  - TranslateAlias
  - WasKeyPressed
  - WasKeyReleased
  - WasKeyTyped
  - WasMouseDoublePressed
  - WasMousePressed
  - WasMouseReleased

- **jit**
  - opt
    - start
  - util
    - funcbc
    - funcinfo
    - funck
    - funcuvname
    - ircalladdr
    - traceexitstub
    - traceinfo
    - traceir
    - tracek
    - tracemc
    - tracesnap
  - arch
  - os
  - version
  - version_num
  - attach
  - flush
  - off
  - on
  - status

- **killicon**
  - Add
  - AddAlias
  - AddFont
  - AddTexCoord
  - Draw
  - Exists
  - GetSize
  - Render

- **language**
  - Add
  - GetPhrase

- **list**
  - Add
  - Contains
  - Get
  - GetEntry
  - GetForEdit
  - GetTable
  - HasEntry
  - RemoveEntry
  - Set

- **markup**
  - Color
  - Escape
  - Parse

- **math**
  - ease
    - InBack
    - InBounce
    - InCirc
    - InCubic
    - InElastic
    - InExpo
    - InOutBack
    - InOutBounce
    - InOutCirc
    - InOutCubic
    - InOutElastic
    - InOutExpo
    - InOutQuad
    - InOutQuart
    - InOutQuint
    - InOutSine
    - InQuad
    - InQuart
    - InQuint
    - InSine
    - OutBack
    - OutBounce
    - OutCirc
    - OutCubic
    - OutElastic
    - OutExpo
    - OutQuad
    - OutQuart
    - OutQuint
    - OutSine
  - huge
  - pi
  - tau
  - abs
  - acos
  - AngleDifference
  - Approach
  - ApproachAngle
  - asin
  - atan
  - atan2
  - BinToInt
  - BSplinePoint
  - calcBSplineN
  - ceil
  - CHSpline
  - Clamp
  - cos
  - cosh
  - CubicBezier
  - deg
  - Dist
  - Distance
  - DistanceSqr
  - EaseInOut
  - exp
  - Factorial
  - floor
  - fmod
  - frexp
  - IntToBin
  - IsNearlyEqual
  - ldexp
  - log
  - log10
  - max
  - min
  - mod
  - modf
  - NormalizeAngle
  - pow
  - QuadraticBezier
  - rad
  - Rand
  - random
  - randomseed
  - Remap
  - Round
  - sin
  - sinh
  - SnapTo
  - sqrt
  - tan
  - tanh
  - TimeFraction
  - Truncate

- **matproxy**
  - ActiveList
  - ProxyList
  - Add
  - Call
  - Init
  - ShouldOverrideProxy

- **menu**
  - RecordFrame

- **menubar**
  - Init
  - IsParent
  - ParentTo

- **mesh**
  - AdvanceVertex
  - Begin
  - Color
  - End
  - Normal
  - Position
  - Quad
  - QuadEasy
  - Specular
  - TangentS
  - TangentT
  - TexCoord
  - UserData
  - VertexCount

- **motionsensor**
  - BuildSkeleton
  - ChooseBuilderFromEntity
  - GetColourMaterial
  - GetSkeleton
  - IsActive
  - IsAvailable
  - ProcessAngle
  - ProcessAnglesTable
  - ProcessPositionTable
  - Start
  - Stop

- **navmesh**
  - AddWalkableSeed
  - BeginGeneration
  - ClearWalkableSeeds
  - CreateNavArea
  - CreateNavLadder
  - Find
  - FindInBox
  - GetAllNavAreas
  - GetBlockedAreas
  - GetEditCursorPosition
  - GetGroundHeight
  - GetMarkedArea
  - GetMarkedLadder
  - GetNavArea
  - GetNavAreaByID
  - GetNavAreaCount
  - GetNavLadderByID
  - GetNearestNavArea
  - GetPlayerSpawnName
  - IsGenerating
  - IsLoaded
  - Load
  - Reset
  - Save
  - SetMarkedArea
  - SetMarkedLadder
  - SetPlayerSpawnName

- **net**
  - ReadVars
  - Receivers
  - WriteVars
  - Abort
  - Broadcast
  - BytesLeft
  - BytesWritten
  - Incoming
  - ReadAngle
  - ReadBit
  - ReadBool
  - ReadColor
  - ReadData
  - ReadDouble
  - ReadEntity
  - ReadFloat

```

--------------------------------

### GMod Data Structures: Sound and Lighting

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519490

Data structures for sound emission, dynamic lights, and local lights.

```lua
DynamicLight
EmitSoundInfo
LocalLight
SoundData
SoundHintData
```

--------------------------------

### GMod Lua: Query Server List

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A526509

Initiates a query to find available game servers based on specified criteria.

```lua
serverlist.Query( filter, callback )
```

--------------------------------

### Entity - Get Num BodyGroups

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A513972

Returns the number of bodygroups an entity's model possesses. This is an alternative way to get the count of bodygroups.

```Lua
entity:GetNumBodyGroups()
```

--------------------------------

### Entity - Get Num BodyGroups

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

Returns the number of bodygroups an entity's model possesses. This is an alternative way to get the count of bodygroups.

```Lua
entity:GetNumBodyGroups()
```

--------------------------------

### Entity Initialization and Setup

Source: https://wiki.facepunch.com/gmod/HTML~history

Functions for initializing and setting up entities, including their base properties and engine schedules.

```lua
-- Example: Initialize an entity
if self.Initialize then
    self:Initialize()
end
```

--------------------------------

### ConCommand Registration and Execution

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A526509

Allows developers to create and manage console commands. This includes registering new commands, handling their execution, and providing auto-completion suggestions.

```lua
-- Register a Console Command
concommand.Add("my_command", function(ply, cmd, args)
  print("My command executed!")
end)

-- Run a Console Command
concommand.Run("my_command", "arg1 arg2") -- Executes 'my_command' with arguments
```

--------------------------------

### Render: Get and Set View Setup

Source: https://wiki.facepunch.com/gmod/GM%3AWorkshopStart~edit

Functions to retrieve the current view setup parameters and to set new view setup parameters for the camera.

```lua
render.GetViewSetup()
render.SetViewSetup(setup)
```

--------------------------------

### Render Functions - Other

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Miscellaneous rendering functions, including setting scissor rectangles, managing shadows, and tone mapping.

```lua
Clear
ClearDepth
CopyTexture
CullMode
DepthRange
GetDXLevel
GetHDREnabled
GetToneMappingScaleLinear
RedownloadAllLightmaps
RenderFlashlights
RenderHUD
ResetToneMappingScale
SetGoalToneMappingScale
SetLightmapTexture
SetScissorRect
SetShadowColor
SetShadowDirection
SetShadowDistance
SetShadowsDisabled
```

--------------------------------

### Garry's Mod Player Guides

Source: https://wiki.facepunch.com/gmod/Schedule%3AInit~edit

This section lists various guides for players of Garry's Mod, covering topics such as managing addons, finding multiplayer games, and utilizing in-game tools like the Physics Gun. It serves as a beginner-friendly resource for new and existing players.

```markdown
# Garry's Mod Wiki

## Player Guides

* Addons
* Addons Menu
* Addons Usage
* FAQ
* Finding a Multiplayer Game
* How To - Physics Gun (Physgun)
* Main Menu
* Opening The Spawnmenu
* Problems Menu
* Quick Start
* Spawning Props
* The Context Menu
* Using Tools

```

--------------------------------

### Properties Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Functions for managing entity properties.

```APIDOC
## Properties Functions

### Description
Manages entity properties, including listing, adding, and removing properties. It also allows checking if an entity can be targeted, getting the hovered entity, handling screen clicks, and opening entity menus.

### Methods
- List
- Add
- CanBeTargeted
- GetHovered
- OnScreenClick
- OpenEntityMenu
- Remove
```

--------------------------------

### GMod Lua: Get Prop Table from Spawnmenu

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Retrieves the table of properties associated with a specific prop in the spawnmenu.

```lua
spawnmenu.GetPropTable( propName )
```

--------------------------------

### File Browser Navigation and Setup

Source: https://wiki.facepunch.com/gmod/NPC%3AGetMinMoveCheckDist~history

Covers methods for setting up and navigating the `DFileBrowser`, including getting the current folder, setting file types, and setting up the tree view for directories.

```Lua
-- Getting the current folder path in the file browser
local currentFolder = FileBrowser:GetCurrentFolder()

-- Setting the file types to be displayed
-- FileBrowser:SetFileTypes( { "*.mdl" } )
```

--------------------------------

### GMod Lua: Get Custom Prop Table

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Retrieves a table containing custom properties for props in the spawnmenu.

```lua
spawnmenu.GetCustomPropTable( propName )
```

--------------------------------

### GMod Lua: Get Creation Tabs from Spawnmenu

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Returns a list of all creation tabs currently added to the spawnmenu.

```lua
spawnmenu.GetCreationTabs()
```

--------------------------------

### GMod Lua: Query Server List

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519166

Initiates a query to find available game servers based on specified criteria.

```lua
serverlist.Query( filter, callback )
```

--------------------------------

### GMod Lua: Get Content Type from Spawnmenu

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Retrieves information about a specific content type registered in the spawnmenu.

```lua
spawnmenu.GetContentType( name )
```

--------------------------------

### Render Functions - Lighting and Materials

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Functions for controlling lighting, materials, and shadows.

```APIDOC
## Render Functions - Lighting and Materials

### Description
Manages lighting and material properties, including setting ambient light, color modulation, and shadow properties. It also allows for overriding material behavior and setting specific lighting modes.

### Methods
- BrushMaterialOverride
- ComputeDynamicLighting
- ComputeLighting
- ComputePixelDiameterOfSphere
- GetAmbientLightColor
- GetLightColor
- SetAmbientLight
- SetColorModulation
- SetLightingMode
- SetLightingOrigin
- SetLightmapTexture
- SetLocalModelLights
- SetModelLighting
- SetShadowColor
- SetShadowDirection
- SetShadowDistance
- SetShadowsDisabled
```

--------------------------------

### GMod Lua: Get Active Control Panel

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Retrieves the name of the currently active control panel in the spawnmenu.

```lua
spawnmenu.ActiveControlPanel()
```

--------------------------------

### GMod Lua: Query Server List

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A513972

Initiates a query to find available game servers based on specified criteria.

```lua
serverlist.Query( filter, callback )
```

--------------------------------

### GMod Lua: Get Sound Properties

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Retrieves the properties (like volume, pitch, etc.) of a registered sound.

```lua
sound.GetProperties( soundName )
```

--------------------------------

### Start Function

Source: https://wiki.facepunch.com/gmod/Player%3AAddPlayerOption~history

Initiates a process or connection.

```APIDOC
## Start Function

### Description
Initiates a process or establishes a connection.

### Function
- `Start()`
```

--------------------------------

### GMod Lua: Get Player List from Server

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Retrieves a list of players currently connected to a specified server.

```lua
serverlist.PlayerList( ip, port, callback )
```

--------------------------------

### Input Module

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

Functions for handling user input.

```APIDOC
## Input Module

### Description
Functions for handling user input.

### Endpoints
- `input.CheckKeyTrapping()`
- `input.GetAnalogValue(axis)`
- `input.GetCursorPos()`
- `input.GetKeyCode(keyName)`
- `input.GetKeyName(keyCode)`
- `input.IsButtonDown(button)`
- `input.IsControlDown()`
- `input.IsKeyDown(keyName)`
- `input.IsKeyTrapping()`
- `input.IsMouseDown(button)`
- `input.IsShiftDown()`
- `input.LookupBinding(command)`
- `input.LookupKeyBinding(keyName)`
- `input.SelectWeapon(weaponName)`
- `input.SetCursorPos(x, y)`
- `input.StartKeyTrapping()`
- `input.TranslateAlias(aliasName)`
- `input.WasKeyPressed(keyName)`
- `input.WasKeyReleased(keyName)`
- `input.WasKeyTyped(keyName)`
- `input.WasMouseDoublePressed(button)`
- `input.WasMousePressed(button)`
- `input.WasMouseReleased(button)`
```

--------------------------------

### GMod Lua: Get Scripted Entity Type

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Returns the class name of a given scripted entity instance.

```lua
scripted_ents.GetType( ent )
```

--------------------------------

### Task Execution and Initialization

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

This section covers functions related to task execution and initialization in Garry's Mod. It includes methods for initializing tasks, running them, and checking their type.

```lua
task:Init()
task:InitEngine()
task:InitFunctionName( name )
task:IsEngineType()
task:IsFNameType()
task:Run()
task:Run_FName()
task:Start()
task:Start_FName()

```

--------------------------------

### Hook Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A528523

Manages Lua hooks, allowing developers to add, call, get, and remove hook functions.

```APIDOC
## Hook Functions

### Description
Provides functionality for managing and executing Lua hooks, enabling event-driven programming.

### Endpoints
- `Add`
- `Call`
- `GetTable`
- `Remove`
- `Run`
```

--------------------------------

### GMod Entity: GetChildBones

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Gets a list of child bones for a given bone. Used for skeleton hierarchy traversal.

```Lua
Entity:GetChildBones(boneName)
```

--------------------------------

### GMod Lua: Query Server List

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A554509

Initiates a query to find available game servers based on specified criteria.

```lua
serverlist.Query( filter, callback )
```

--------------------------------

### GMod Entity: GetBoneParent

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Gets the name of the parent bone for a given bone. Used for understanding skeleton hierarchy.

```Lua
Entity:GetBoneParent(boneName)
```

--------------------------------

### Entity Initialization and Setup

Source: https://wiki.facepunch.com/gmod/Entity%3AInitializeAsClientEntity~history

Functions for initializing and setting up entities, including core initialization logic and handling post-initialization procedures.

```lua
-- Initialize the entity
function ENTITY:Initialize()
  -- Setup entity properties and components
end

-- Create internal schedules for the entity
function ENTITY:CreateSchedulesInternal()
  -- Define entity's behavioral schedules
end

-- Callback after entity copy operations are finished
function ENTITY:OnEntityCopyTableFinish()
  -- Post-copy setup
end
```

--------------------------------

### GMod Entity: GetBoneMatrix

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Gets the world-space transformation matrix for a specific bone. Used for precise bone manipulation.

```Lua
Entity:GetBoneMatrix(boneName)
```

--------------------------------

### Entity Lifecycle and Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A552474

Functions for managing the lifecycle of entities, including spawning, removing, and respawning.

```lua
GibBreakClient()
GibBreakServer()
InitializeAsClientEntity()
InstallDataTable()
InvalidateBoneCache()
IsDormant()
IsInWorld()
IsLagCompensated()
IsMarkedForDeletion()
IsNextBot()
IsNPC()
IsPlayer()
IsRagdoll()
IsScripted()
IsSequenceFinished()
IsSolid()
IsValid()
IsValidLayer()
IsVehicle()
IsWeapon()
IsWidget()
IsWorld()
MakePhysicsObjectAShadow()
MarkShadowAsDirty()
PhysicsDestroy()
PhysicsFromMesh()
PhysicsInit()
PhysicsInitBox()
PhysicsInitConvex()
PhysicsInitMultiConvex()
PhysicsInitShadow()
PhysicsInitSphere()
PhysicsInitStatic()
PhysWake()
PlayScene()
PrecacheGibs()
RagdollSolve()
RagdollStopControlling()
RagdollUpdatePhysics()
Remove()
RemoveAllDecals()
RemoveAllGestures()
RemoveCallback()
RemoveCallOnRemove()
RemoveEffects()
RemoveEFlags()
RemoveFlags()
RemoveFromMotionController()
RemoveGesture()
RemoveInternalConstraint()
RemoveSolidFlags()
RemoveSpawnFlags()
ResetSequence()
ResetSequenceInfo()
Respawn()
RestartGesture()
RestoreNetworkVars()
SendViewModelMatchingSequence()
SetAbsVelocity()
SetAnimation()
SetAnimTime()
SetAttachment()
SetBloodColor()
SetBodygroup()
SetBodyGroups()
SetBoneController()
SetBoneMatrix()
SetBonePosition()
SetCollisionBounds()
SetCollisionBoundsWS()
SetCollisionGroup()
SetColor()
SetColor4Part()
SetCreator()
SetCustomCollisionCheck()
SetCycle()
SetDTAngle()
SetDTBool()
SetDTEntity()
SetDTFloat()
SetDTInt()
SetDTString()
SetDTVector()
SetElasticity()
SetEntity()
SetEyeTarget()
SetFlexScale()
SetFlexWeight()
SetFriction()
SetGravity()
SetGroundEntity()
SetHealth()
SetHitboxSet()
SetIK()
SetKeyValue()
SetLagCompensated()
SetLayerBlendIn()
SetLayerBlendOut()
SetLayerCycle()
SetLayerDuration()
SetLayerLooping()
SetLayerPlaybackRate()
SetLayerPriority()
SetLayerSequence()
SetLayerWeight()
SetLegacyTransform()
SetLightingOriginEntity()
SetLocalAngles()
SetLocalAngularVelocity()
SetLocalPos()
SetLocalVelocity()
SetLOD()
SetMaterial()
SetMaxHealth()
SetMaxYawSpeed()
SetModel()
SetModelName()
SetModelScale()
SetMoveCollide()
SetMoveParent()
SetMoveType()
SetName()
SetNetworkAngles()
SetNetworked2Angle()
SetNetworked2Bool()
SetNetworked2Entity()
SetNetworked2Float()
SetNetworked2Int()
SetNetworked2String()
SetNetworked2Var()
SetNetworked2VarProxy()
SetNetworked2Vector()
SetNetworkedAngle()
SetNetworkedBool()
SetNetworkedEntity()
SetNetworkedFloat()
SetNetworkedInt()
SetNetworkedNumber()
SetNetworkedString()
```

--------------------------------

### GMod Entity: GetBoneController

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Gets the current value of a bone controller for a specific bone. Used for procedural animation.

```Lua
Entity:GetBoneController(boneName, controllerIndex)
```

--------------------------------

### GMod Lua: Query Server List

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519490

Initiates a query to find available game servers based on specified criteria.

```lua
serverlist.Query( filter, callback )
```

--------------------------------

### GMod Entity: GetBodyGroups

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Gets a list of all bodygroups and their current settings for the entity's model. Returns a table.

```Lua
Entity:GetBodyGroups()
```

--------------------------------

### GMod Entity: GetBodygroupCount

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Gets the total number of bodygroups available for the entity's model. Returns an integer.

```Lua
Entity:GetBodygroupCount()
```

--------------------------------

### GWEN UI Utility and Control Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A528523

Miscellaneous utility functions for GWEN, including loading controls, executing code, managing focus, and interacting with the browser.

```Lua
Exec()
Find()
GetClassName()
GetHTMLMaterial()
GetDockMargin()
GetDockPadding()
GetFont()
GetHTMLMaterial()
GetSkin()
GetTable()
GetTooltip()
GetTooltipDelay()
GetTooltipPanel()
GetValidReceiverSlot()
GetValue()
GoBack()
GoForward()
GoToHistoryOffset()
GotoTextEnd()
GotoTextStart()
GWEN_SetCheckboxText()
GWEN_SetControlName()
GWEN_SetDock()
GWEN_SetHorizontalAlign()
GWEN_SetMargin()
GWEN_SetMax()
GWEN_SetMin()
GWEN_SetPosition()
GWEN_SetSize()
GWEN_SetText()
Hide()
InvalidateLayout()
IsLoading()
IsMarkedForDeletion()
IsPopup()
IsSelectable()
IsSelected()
IsWorldClicker()
LerpPositions()
LoadControlsFromFile()
LoadControlsFromString()
LoadGWENFile()
LoadGWENString()
LoadTGAImage()
LocalCursorPos()
LocalToScreen()
MoveToAfter()
NewAnimation()
NewObject()
NewObjectCallback()
OpenURL()
ParentToHUD()
Paste()
PositionLabel()
Prepare()
Queue()
RebuildSpawnIcon()
RebuildSpawnIconEx()
Refresh()
Remove()
ResetAllFades()
RunJavascript()
SaveUndoState()
ScreenToLocal()
SelectAll()
SelectAllOnFocus()
SelectAllText()
SelectNone()
SetAllowNonAsciiCharacters()
SetAnimationEnabled()
SetDrawOnTop()
SetFocusTopLevel()
SetHeight()
SetKeyBoardInputEnabled()
SetMinimumSize()
SetOpenLinksExternally()
SetPlayer()
SetRenderInScreenshots()
SetSelectable()
SetSelected()
SetSpawnIcon()
SetSteamID()
SetTabPosition()
SetTerm()
SetTextInset()
SetTextSelectionColors()
SetToFullHeight()
SetTooltip()
SetTooltipDelay()
SetTooltipPanel()
SetTooltipPanelOverride()
SetUnderlineFont()
SetURL()
SetVerticalScrollbarEnabled()
SetWide()
SetWidth()
SetWorldClicker()
SetX()
SetY()
SetZPos()
SizeTo()
SlideDown()
SlideUp()
Stop()
StopLoading()
ToggleSelection()
Undo()
UnselectAll()
```

--------------------------------

### DListView Methods

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Comprehensive methods for DListViews, covering column management, line manipulation, sorting, and selection.

```Lua
DListView:DoDoubleClick()
DListView:OnRowRightClick()
DListView:OnRowSelected()
DListView:AddColumn()
DListView:AddLine()
DListView:ClearSelection()
DListView:ColumnWidth()
DListView:DataLayout()
DListView:DisableScrollbar()
DListView:FixColumnsLayout()
DListView:GetCanvas()
DListView:GetDataHeight()
DListView:GetDirty()
DListView:GetHeaderHeight()
DListView:GetHideHeaders()
DListView:GetInnerTall()
DListView:GetLine()
DListView:GetLines()
DListView:GetMultiSelect()
DListView:GetSelected()
DListView:GetSelectedLine()
DListView:GetSortable()
DListView:GetSortedID()
DListView:OnClickLine()
DListView:OnRequestResize()
DListView:RemoveLine()
DListView:SelectFirstItem()
DListView:SelectItem()
DListView:SetDataHeight()
DListView:SetDirty()
DListView:SetHeaderHeight()
DListView:SetHideHeaders()
DListView:SetMultiSelect()
DListView:SetSortable()
DListView:SortByColumn()
DListView:SortByColumns()
```

--------------------------------

### GMod Entity: GetBodygroup

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Gets the current setting of a specific bodygroup on the entity's model. Returns an integer.

```Lua
Entity:GetBodygroup(bodygroupIndex)
```

--------------------------------

### Entity Lifecycle and Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517283

Functions for managing the lifecycle of entities, including spawning, removing, and respawning.

```lua
GibBreakClient()
GibBreakServer()
InitializeAsClientEntity()
InstallDataTable()
InvalidateBoneCache()
IsDormant()
IsInWorld()
IsLagCompensated()
IsMarkedForDeletion()
IsNextBot()
IsNPC()
IsPlayer()
IsRagdoll()
IsScripted()
IsSequenceFinished()
IsSolid()
IsValid()
IsValidLayer()
IsVehicle()
IsWeapon()
IsWidget()
IsWorld()
MakePhysicsObjectAShadow()
MarkShadowAsDirty()
PhysicsDestroy()
PhysicsFromMesh()
PhysicsInit()
PhysicsInitBox()
PhysicsInitConvex()
PhysicsInitMultiConvex()
PhysicsInitShadow()
PhysicsInitSphere()
PhysicsInitStatic()
PhysWake()
PlayScene()
PrecacheGibs()
RagdollSolve()
RagdollStopControlling()
RagdollUpdatePhysics()
Remove()
RemoveAllDecals()
RemoveAllGestures()
RemoveCallback()
RemoveCallOnRemove()
RemoveEffects()
RemoveEFlags()
RemoveFlags()
RemoveFromMotionController()
RemoveGesture()
RemoveInternalConstraint()
RemoveSolidFlags()
RemoveSpawnFlags()
ResetSequence()
ResetSequenceInfo()
Respawn()
RestartGesture()
RestoreNetworkVars()
SendViewModelMatchingSequence()
SetAbsVelocity()
SetAnimation()
SetAnimTime()
SetAttachment()
SetBloodColor()
SetBodygroup()
SetBodyGroups()
SetBoneController()
SetBoneMatrix()
SetBonePosition()
SetCollisionBounds()
SetCollisionBoundsWS()
SetCollisionGroup()
SetColor()
SetColor4Part()
SetCreator()
SetCustomCollisionCheck()
SetCycle()
SetDTAngle()
SetDTBool()
SetDTEntity()
SetDTFloat()
SetDTInt()
SetDTString()
SetDTVector()
SetElasticity()
SetEntity()
SetEyeTarget()
SetFlexScale()
SetFlexWeight()
SetFriction()
SetGravity()
SetGroundEntity()
SetHealth()
SetHitboxSet()
SetIK()
SetKeyValue()
SetLagCompensated()
SetLayerBlendIn()
SetLayerBlendOut()
SetLayerCycle()
SetLayerDuration()
SetLayerLooping()
SetLayerPlaybackRate()
SetLayerPriority()
SetLayerSequence()
SetLayerWeight()
SetLegacyTransform()
SetLightingOriginEntity()
SetLocalAngles()
SetLocalAngularVelocity()
SetLocalPos()
SetLocalVelocity()
SetLOD()
SetMaterial()
SetMaxHealth()
SetMaxYawSpeed()
SetModel()
SetModelName()
SetModelScale()
SetMoveCollide()
SetMoveParent()
SetMoveType()
SetName()
SetNetworkAngles()
SetNetworked2Angle()
SetNetworked2Bool()
SetNetworked2Entity()
SetNetworked2Float()
SetNetworked2Int()
SetNetworked2String()
SetNetworked2Var()
SetNetworked2VarProxy()
SetNetworked2Vector()
SetNetworkedAngle()
SetNetworkedBool()
SetNetworkedEntity()
SetNetworkedFloat()
SetNetworkedInt()
SetNetworkedNumber()
SetNetworkedString()
```

--------------------------------

### OS API

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A526509

Functions for interacting with the operating system's time and date.

```APIDOC
## OS API

### Description
Provides access to system time and date functions.

### Endpoints
- `os.clock()`: Returns the current CPU time used by the program.
- `os.date([format], [time])`: Returns a formatted date and time string.
- `os.difftime(t2, t1)`: Returns the difference in seconds between two time values.
- `os.time([table])`: Returns the current time as a number or a table representing a specific time.

```

--------------------------------

### Task Execution and Initialization

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519166

This section covers functions related to task execution and initialization in Garry's Mod. It includes methods for initializing tasks, running them, and checking their type.

```lua
task:Init()
task:InitEngine()
task:InitFunctionName( name )
task:IsEngineType()
task:IsFNameType()
task:Run()
task:Run_FName()
task:Start()
task:Start_FName()

```

--------------------------------

### GMod Entity: GetBaseVelocity

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Gets the base velocity of the entity, often used in physics calculations. Returns a vector.

```Lua
Entity:GetBaseVelocity()
```

--------------------------------

### Package Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517162

Functions related to package management, including checking loaded packages and viewing all available packages.

```lua
-- Package Functions
package.loaded()
package.seeall()
```

--------------------------------

### Physics Environment Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Functions for configuring and querying the physics environment.

```APIDOC
## Physics Environment Functions

### Description
Manages physics simulation settings, including adding surface data, getting/setting air density, gravity, and performance settings, as well as checking physics pause state.

### Methods
- AddSurfaceData
- GetAirDensity
- GetGravity
- GetLastSimulationTime
- GetPerformanceSettings
- GetPhysicsPaused
- SetAirDensity
- SetGravity
- SetPerformanceSettings
- SetPhysicsPaused
```

--------------------------------

### GMod Entity: GetClass

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A561175

Gets the class name of the entity. Returns a string.

```Lua
Entity:GetClass()
```

--------------------------------

### Garry's Mod Animation and Models

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

This section discusses player animations, model compilation, LOD settings, and using viewmodel hands, along with details on ValveBiped bones.

```lua
-- Player Animations
-- Working with character animations in Garry's Mod.

-- Player model compilation
-- The process of compiling custom player models.

-- Player model LOD settings
-- Optimizing models using Level of Detail (LOD).

-- Using Viewmodel Hands
-- Integrating and controlling first-person viewmodel hands.

-- ValveBiped Bones
-- Understanding the bone structure of Valve's character models.
```

--------------------------------

### GMod Entity: GetClass

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A554509

Gets the class name of the entity. Returns a string.

```Lua
Entity:GetClass()
```

--------------------------------

### GMod Entity: GetClass

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A552474

Gets the class name of the entity. Returns a string.

```Lua
Entity:GetClass()
```

--------------------------------

### Presets Module

Source: https://wiki.facepunch.com/gmod/Player%3AStartSprinting~edit

Manages game presets and configurations.

```APIDOC
## Presets Module

### Description
Functions for managing game presets, including adding, removing, renaming, and checking for existence.

### Methods
- Add
- BadNameAlert
- Exists
- GetTable
- OverwritePresetPrompt
- Remove
- Rename
```

--------------------------------

### GMod Entity: GetClass

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A528523

Gets the class name of the entity. Returns a string.

```Lua
Entity:GetClass()
```

--------------------------------

### Package Module

Source: https://wiki.facepunch.com/gmod/Player%3AStartSprinting~edit

Manages loaded packages and their visibility.

```APIDOC
## Package Module

### Description
Functions for checking loaded packages and viewing all available packages.

### Methods
- loaded
- seeall
```

--------------------------------

### Create Binary Modules: Premake

Source: https://wiki.facepunch.com/gmod/Entity%3AGetBrushPlane~history

Instructions for creating binary modules using Premake, including script setup for generating build configurations.

```lua
workspace "GmodModule"
    configurations { "Debug", "Release" }

    project "MyGmodModule"
        kind "SharedLib"
        language "C++"
        cppdialect "C++17"
        targetdir "bin/%{cfg.buildcfg}"

        files { "module.cpp" }
        links { "GMOD" }
```

--------------------------------

### GMod Entity: GetClass

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519490

Gets the class name of the entity. Returns a string.

```Lua
Entity:GetClass()
```

--------------------------------

### Player Module

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A552474

Functions for managing players.

```APIDOC
## player.CreateNextBot

### Description
Creates the next available bot.

### Method
N/A

### Endpoint
N/A

## player.GetAll

### Description
Returns a table of all players.

### Method
N/A

### Endpoint
N/A

## player.GetBots

### Description
Returns a table of all bots.

### Method
N/A

### Endpoint
N/A

## player.GetByAccountID

### Description
Gets a player by their account ID.

### Method
N/A

### Endpoint
N/A

## player.GetByID

### Description
Gets a player by their unique ID.

### Method
N/A

### Endpoint
N/A

## player.GetBySteamID

### Description
Gets a player by their Steam ID.

### Method
N/A

### Endpoint
N/A

## player.GetBySteamID64

### Description
Gets a player by their 64-bit Steam ID.

### Method
N/A

### Endpoint
N/A

## player.GetByUniqueID

### Description
Gets a player by their unique identifier.

### Method
N/A

### Endpoint
N/A

## player.GetCount

### Description
Returns the total number of players.

### Method
N/A

### Endpoint
N/A

## player.GetCountConnecting

### Description
Returns the number of players currently connecting.

### Method
N/A

### Endpoint
N/A

## player.GetHumans

### Description
Returns a table of all human players.

### Method
N/A

### Endpoint
N/A

## player.Iterator

### Description
Returns an iterator for players.

### Method
N/A

### Endpoint
N/A
```

--------------------------------

### Garry's Mod Entity AI and Pathfinding

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

This covers the creation of NextBot NPCs and implementing simple pathfinding algorithms for AI entities within Garry's Mod.

```lua
-- NextBot NPC Creation
-- Creating advanced AI characters using the NextBot system.

-- Simple Pathfinding
-- Implementing basic pathfinding logic for NPCs.
```

--------------------------------

### Tracer Origin Retrieval

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519490

Function to get the origin point for weapon tracers.

```Lua
GetTracerOrigin
```

--------------------------------

### Task API

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A528523

Functions for initializing and running engine tasks.

```APIDOC
## Task API

### Description
Handles the initialization and execution of various engine tasks.

### Methods
- **Init**: Initializes a task.
- **InitEngine**: Initializes an engine-specific task.
- **InitFunctionName**: Initializes a task using a function name.
- **IsEngineType**: Checks if the task is of an engine type.
- **IsFNameType**: Checks if the task is of a FName type.
- **Run**: Executes the task.
- **Run_FName**: Executes the task using a FName.
- **Start**: Starts the task.
- **Start_FName**: Starts the task using a FName.

```

--------------------------------

### GMod Entity: GetClass

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517162

Gets the class name of the entity. Returns a string.

```Lua
Entity:GetClass()
```

--------------------------------

### Garry's Mod - Developer Reference: Game Content Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

Reference for functions related to loading game content, such as AddonMaterial.

```lua
-- AddonMaterial
-- Loads a material file from an addon.
```

--------------------------------

### Entity Lifecycle and Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A513972

Functions for managing the lifecycle of entities, including spawning, removing, and respawning.

```lua
GibBreakClient()
GibBreakServer()
InitializeAsClientEntity()
InstallDataTable()
InvalidateBoneCache()
IsDormant()
IsInWorld()
IsLagCompensated()
IsMarkedForDeletion()
IsNextBot()
IsNPC()
IsPlayer()
IsRagdoll()
IsScripted()
IsSequenceFinished()
IsSolid()
IsValid()
IsValidLayer()
IsVehicle()
IsWeapon()
IsWidget()
IsWorld()
MakePhysicsObjectAShadow()
MarkShadowAsDirty()
PhysicsDestroy()
PhysicsFromMesh()
PhysicsInit()
PhysicsInitBox()
PhysicsInitConvex()
PhysicsInitMultiConvex()
PhysicsInitShadow()
PhysicsInitSphere()
PhysicsInitStatic()
PhysWake()
PlayScene()
PrecacheGibs()
RagdollSolve()
RagdollStopControlling()
RagdollUpdatePhysics()
Remove()
RemoveAllDecals()
RemoveAllGestures()
RemoveCallback()
RemoveCallOnRemove()
RemoveEffects()
RemoveEFlags()
RemoveFlags()
RemoveFromMotionController()
RemoveGesture()
RemoveInternalConstraint()
RemoveSolidFlags()
RemoveSpawnFlags()
ResetSequence()
ResetSequenceInfo()
Respawn()
RestartGesture()
RestoreNetworkVars()
SendViewModelMatchingSequence()
SetAbsVelocity()
SetAnimation()
SetAnimTime()
SetAttachment()
SetBloodColor()
SetBodygroup()
SetBodyGroups()
SetBoneController()
SetBoneMatrix()
SetBonePosition()
SetCollisionBounds()
SetCollisionBoundsWS()
SetCollisionGroup()
SetColor()
SetColor4Part()
SetCreator()
SetCustomCollisionCheck()
SetCycle()
SetDTAngle()
SetDTBool()
SetDTEntity()
SetDTFloat()
SetDTInt()
SetDTString()
SetDTVector()
SetElasticity()
SetEntity()
SetEyeTarget()
SetFlexScale()
SetFlexWeight()
SetFriction()
SetGravity()
SetGroundEntity()
SetHealth()
SetHitboxSet()
SetIK()
SetKeyValue()
SetLagCompensated()
SetLayerBlendIn()
SetLayerBlendOut()
SetLayerCycle()
SetLayerDuration()
SetLayerLooping()
SetLayerPlaybackRate()
SetLayerPriority()
SetLayerSequence()
SetLayerWeight()
SetLegacyTransform()
SetLightingOriginEntity()
SetLocalAngles()
SetLocalAngularVelocity()
SetLocalPos()
SetLocalVelocity()
SetLOD()
SetMaterial()
SetMaxHealth()
SetMaxYawSpeed()
SetModel()
SetModelName()
SetModelScale()
SetMoveCollide()
SetMoveParent()
SetMoveType()
SetName()
SetNetworkAngles()
SetNetworked2Angle()
SetNetworked2Bool()
SetNetworked2Entity()
SetNetworked2Float()
SetNetworked2Int()
SetNetworked2String()
SetNetworked2Var()
SetNetworked2VarProxy()
SetNetworked2Vector()
SetNetworkedAngle()
SetNetworkedBool()
SetNetworkedEntity()
SetNetworkedFloat()
SetNetworkedInt()
SetNetworkedNumber()
SetNetworkedString()
```

--------------------------------

### GMod Lua: Query Server List

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517162

Initiates a query to find available game servers based on specified criteria.

```lua
serverlist.Query( filter, callback )
```

--------------------------------

### GMod Entity: GetClass

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517161

Gets the class name of the entity. Returns a string.

```Lua
Entity:GetClass()
```

--------------------------------

### Effect Functions: Rendering and Tracing

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517161

Provides functions for rendering effects, getting tracer positions, and initialization.

```lua
EFFECT.Init( effect )\nEFFECT.Render( effect )\nEFFECT.GetTracerShootPos( effect )
```

--------------------------------

### Entity Lifecycle and Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517161

Functions for managing the lifecycle of entities, including spawning, removing, and respawning.

```lua
GibBreakClient()
GibBreakServer()
InitializeAsClientEntity()
InstallDataTable()
InvalidateBoneCache()
IsDormant()
IsInWorld()
IsLagCompensated()
IsMarkedForDeletion()
IsNextBot()
IsNPC()
IsPlayer()
IsRagdoll()
IsScripted()
IsSequenceFinished()
IsSolid()
IsValid()
IsValidLayer()
IsVehicle()
IsWeapon()
IsWidget()
IsWorld()
MakePhysicsObjectAShadow()
MarkShadowAsDirty()
PhysicsDestroy()
PhysicsFromMesh()
PhysicsInit()
PhysicsInitBox()
PhysicsInitConvex()
PhysicsInitMultiConvex()
PhysicsInitShadow()
PhysicsInitSphere()
PhysicsInitStatic()
PhysWake()
PlayScene()
PrecacheGibs()
RagdollSolve()
RagdollStopControlling()
RagdollUpdatePhysics()
Remove()
RemoveAllDecals()
RemoveAllGestures()
RemoveCallback()
RemoveCallOnRemove()
RemoveEffects()
RemoveEFlags()
RemoveFlags()
RemoveFromMotionController()
RemoveGesture()
RemoveInternalConstraint()
RemoveSolidFlags()
RemoveSpawnFlags()
ResetSequence()
ResetSequenceInfo()
Respawn()
RestartGesture()
RestoreNetworkVars()
SendViewModelMatchingSequence()
SetAbsVelocity()
SetAnimation()
SetAnimTime()
SetAttachment()
SetBloodColor()
SetBodygroup()
SetBodyGroups()
SetBoneController()
SetBoneMatrix()
SetBonePosition()
SetCollisionBounds()
SetCollisionBoundsWS()
SetCollisionGroup()
SetColor()
SetColor4Part()
SetCreator()
SetCustomCollisionCheck()
SetCycle()
SetDTAngle()
SetDTBool()
SetDTEntity()
SetDTFloat()
SetDTInt()
SetDTString()
SetDTVector()
SetElasticity()
SetEntity()
SetEyeTarget()
SetFlexScale()
SetFlexWeight()
SetFriction()
SetGravity()
SetGroundEntity()
SetHealth()
SetHitboxSet()
SetIK()
SetKeyValue()
SetLagCompensated()
SetLayerBlendIn()
SetLayerBlendOut()
SetLayerCycle()
SetLayerDuration()
SetLayerLooping()
SetLayerPlaybackRate()
SetLayerPriority()
SetLayerSequence()
SetLayerWeight()
SetLegacyTransform()
SetLightingOriginEntity()
SetLocalAngles()
SetLocalAngularVelocity()
SetLocalPos()
SetLocalVelocity()
SetLOD()
SetMaterial()
SetMaxHealth()
SetMaxYawSpeed()
SetModel()
SetModelName()
SetModelScale()
SetMoveCollide()
SetMoveParent()
SetMoveType()
SetName()
SetNetworkAngles()
SetNetworked2Angle()
SetNetworked2Bool()
SetNetworked2Entity()
SetNetworked2Float()
SetNetworked2Int()
SetNetworked2String()
SetNetworked2Var()
SetNetworked2VarProxy()
SetNetworked2Vector()
SetNetworkedAngle()
SetNetworkedBool()
SetNetworkedEntity()
SetNetworkedFloat()
SetNetworkedInt()
SetNetworkedNumber()
SetNetworkedString()
```

--------------------------------

### GMod Entity: GetClass

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519166

Gets the class name of the entity. Returns a string.

```Lua
Entity:GetClass()
```

--------------------------------

### Properties API

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A528523

Functions for managing entity properties.

```APIDOC
## Properties API

### Description
Provides functions to manage entity properties, including listing, adding, checking targeting capabilities, and interacting with properties via UI elements.

### Endpoints
- **properties.List**: Lists all properties of an entity.
- **properties.Add**: Adds a property to an entity.
- **properties.CanBeTargeted**: Checks if an entity can be targeted by properties.
- **properties.GetHovered**: Gets the entity currently being hovered over.
- **properties.OnScreenClick**: Callback function for when an entity is clicked on screen.
- **properties.OpenEntityMenu**: Opens the properties menu for an entity.
- **properties.Remove**: Removes a property from an entity.
```

--------------------------------

### Entity Lifecycle and Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

Functions for managing the lifecycle of entities, including spawning, removing, and respawning.

```lua
GibBreakClient()
GibBreakServer()
InitializeAsClientEntity()
InstallDataTable()
InvalidateBoneCache()
IsDormant()
IsInWorld()
IsLagCompensated()
IsMarkedForDeletion()
IsNextBot()
IsNPC()
IsPlayer()
IsRagdoll()
IsScripted()
IsSequenceFinished()
IsSolid()
IsValid()
IsValidLayer()
IsVehicle()
IsWeapon()
IsWidget()
IsWorld()
MakePhysicsObjectAShadow()
MarkShadowAsDirty()
PhysicsDestroy()
PhysicsFromMesh()
PhysicsInit()
PhysicsInitBox()
PhysicsInitConvex()
PhysicsInitMultiConvex()
PhysicsInitShadow()
PhysicsInitSphere()
PhysicsInitStatic()
PhysWake()
PlayScene()
PrecacheGibs()
RagdollSolve()
RagdollStopControlling()
RagdollUpdatePhysics()
Remove()
RemoveAllDecals()
RemoveAllGestures()
RemoveCallback()
RemoveCallOnRemove()
RemoveEffects()
RemoveEFlags()
RemoveFlags()
RemoveFromMotionController()
RemoveGesture()
RemoveInternalConstraint()
RemoveSolidFlags()
RemoveSpawnFlags()
ResetSequence()
ResetSequenceInfo()
Respawn()
RestartGesture()
RestoreNetworkVars()
SendViewModelMatchingSequence()
SetAbsVelocity()
SetAnimation()
SetAnimTime()
SetAttachment()
SetBloodColor()
SetBodygroup()
SetBodyGroups()
SetBoneController()
SetBoneMatrix()
SetBonePosition()
SetCollisionBounds()
SetCollisionBoundsWS()
SetCollisionGroup()
SetColor()
SetColor4Part()
SetCreator()
SetCustomCollisionCheck()
SetCycle()
SetDTAngle()
SetDTBool()
SetDTEntity()
SetDTFloat()
SetDTInt()
SetDTString()
SetDTVector()
SetElasticity()
SetEntity()
SetEyeTarget()
SetFlexScale()
SetFlexWeight()
SetFriction()
SetGravity()
SetGroundEntity()
SetHealth()
SetHitboxSet()
SetIK()
SetKeyValue()
SetLagCompensated()
SetLayerBlendIn()
SetLayerBlendOut()
SetLayerCycle()
SetLayerDuration()
SetLayerLooping()
SetLayerPlaybackRate()
SetLayerPriority()
SetLayerSequence()
SetLayerWeight()
SetLegacyTransform()
SetLightingOriginEntity()
SetLocalAngles()
SetLocalAngularVelocity()
SetLocalPos()
SetLocalVelocity()
SetLOD()
SetMaterial()
SetMaxHealth()
SetMaxYawSpeed()
SetModel()
SetModelName()
SetModelScale()
SetMoveCollide()
SetMoveParent()
SetMoveType()
SetName()
SetNetworkAngles()
SetNetworked2Angle()
SetNetworked2Bool()
SetNetworked2Entity()
SetNetworked2Float()
SetNetworked2Int()
SetNetworked2String()
SetNetworked2Var()
SetNetworked2VarProxy()
SetNetworked2Vector()
SetNetworkedAngle()
SetNetworkedBool()
SetNetworkedEntity()
SetNetworkedFloat()
SetNetworkedInt()
SetNetworkedNumber()
SetNetworkedString()
```

--------------------------------

### GMod Entity: GetClass

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517283

Gets the class name of the entity. Returns a string.

```Lua
Entity:GetClass()
```

--------------------------------

### Garry's Mod - C++ Module Creation

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

This covers the process of creating C++ binary modules for Garry's Mod, including build system configurations and C Lua function exposure.

```cpp
// C Lua: Functions
// How to expose C++ functions to be callable from Lua scripts.

// Creating Binary Modules: CMake
// Using CMake as the build system for C++ modules.

// Creating Binary Modules: Premake
// Utilizing Premake as the build system for C++ modules.
```

--------------------------------

### NPC Pathfinding and Navigation

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519166

Functions for advancing along a path, getting path-related information like distance and time to goal, and setting navigation goals. These are core to NPC navigation.

```Lua
AdvancePath( npc )
GetPathDistanceToGoal( npc )
GetPathTimeToGoal( npc )
```

--------------------------------

### DModelPanel Model and Scene Setup

Source: https://wiki.facepunch.com/gmod/GM%3AThink~history

Functions to set the model and start a rendering scene for a DModelPanel, allowing for more complex 3D rendering setups.

```Lua
-- Example: SetModel(modelPanel, "models/props/box.mdl")
-- Example: StartScene(modelPanel)
```

--------------------------------

### Entity Lifecycle and Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A561175

Functions for managing the lifecycle of entities, including spawning, removing, and respawning.

```lua
GibBreakClient()
GibBreakServer()
InitializeAsClientEntity()
InstallDataTable()
InvalidateBoneCache()
IsDormant()
IsInWorld()
IsLagCompensated()
IsMarkedForDeletion()
IsNextBot()
IsNPC()
IsPlayer()
IsRagdoll()
IsScripted()
IsSequenceFinished()
IsSolid()
IsValid()
IsValidLayer()
IsVehicle()
IsWeapon()
IsWidget()
IsWorld()
MakePhysicsObjectAShadow()
MarkShadowAsDirty()
PhysicsDestroy()
PhysicsFromMesh()
PhysicsInit()
PhysicsInitBox()
PhysicsInitConvex()
PhysicsInitMultiConvex()
PhysicsInitShadow()
PhysicsInitSphere()
PhysicsInitStatic()
PhysWake()
PlayScene()
PrecacheGibs()
RagdollSolve()
RagdollStopControlling()
RagdollUpdatePhysics()
Remove()
RemoveAllDecals()
RemoveAllGestures()
RemoveCallback()
RemoveCallOnRemove()
RemoveEffects()
RemoveEFlags()
RemoveFlags()
RemoveFromMotionController()
RemoveGesture()
RemoveInternalConstraint()
RemoveSolidFlags()
RemoveSpawnFlags()
ResetSequence()
ResetSequenceInfo()
Respawn()
RestartGesture()
RestoreNetworkVars()
SendViewModelMatchingSequence()
SetAbsVelocity()
SetAnimation()
SetAnimTime()
SetAttachment()
SetBloodColor()
SetBodygroup()
SetBodyGroups()
SetBoneController()
SetBoneMatrix()
SetBonePosition()
SetCollisionBounds()
SetCollisionBoundsWS()
SetCollisionGroup()
SetColor()
SetColor4Part()
SetCreator()
SetCustomCollisionCheck()
SetCycle()
SetDTAngle()
SetDTBool()
SetDTEntity()
SetDTFloat()
SetDTInt()
SetDTString()
SetDTVector()
SetElasticity()
SetEntity()
SetEyeTarget()
SetFlexScale()
SetFlexWeight()
SetFriction()
SetGravity()
SetGroundEntity()
SetHealth()
SetHitboxSet()
SetIK()
SetKeyValue()
SetLagCompensated()
SetLayerBlendIn()
SetLayerBlendOut()
SetLayerCycle()
SetLayerDuration()
SetLayerLooping()
SetLayerPlaybackRate()
SetLayerPriority()
SetLayerSequence()
SetLayerWeight()
SetLegacyTransform()
SetLightingOriginEntity()
SetLocalAngles()
SetLocalAngularVelocity()
SetLocalPos()
SetLocalVelocity()
SetLOD()
SetMaterial()
SetMaxHealth()
SetMaxYawSpeed()
SetModel()
SetModelName()
SetModelScale()
SetMoveCollide()
SetMoveParent()
SetMoveType()
SetName()
SetNetworkAngles()
SetNetworked2Angle()
SetNetworked2Bool()
SetNetworked2Entity()
SetNetworked2Float()
SetNetworked2Int()
SetNetworked2String()
SetNetworked2Var()
SetNetworked2VarProxy()
SetNetworked2Vector()
SetNetworkedAngle()
SetNetworkedBool()
SetNetworkedEntity()
SetNetworkedFloat()
SetNetworkedInt()
SetNetworkedNumber()
SetNetworkedString()
```

--------------------------------

### UGCPublishWindow:Setup

Source: https://wiki.facepunch.com/gmod/UGCPublishWindow%3ASetup~edit

The Setup function for UGCPublishWindow updates the Workshop items list. It takes the UGC type, file path, image file path, and a handler as arguments.

```APIDOC
## UGCPublishWindow:Setup

### Description
Updates the Workshop items list.

### Method
panel_func

### Endpoint
UGCPublishWindow:Setup

### Parameters
#### Arguments
- **ugcType** (string) - The type / namespace of the WorkshopFileBase that created this panel
- **file** (string) - The File to publish
- **imageFile** (string) - The Image
- **handler** (WorkshopFileBase) - The WorkshopFileBase that created this panel

### Request Example
```lua
UGCPublishWindow:Setup( "addon", "path/to/your/addon.gma", "path/to/your/addon.png", yourWorkshopFileBaseInstance )
```

### Response
This function does not return a value, but modifies the Workshop items list.
```

--------------------------------

### Lua: Render Set View Setup

Source: https://wiki.facepunch.com/gmod/debugoverlay~history

Functions to get the current view setup, which includes camera properties.

```lua
render.GetViewSetup()
```

--------------------------------

### ImageCheckBox State Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519166

Functions for getting and setting the checked state and material of an ImageCheckBox.

```Lua
GetChecked
Set
SetChecked
SetMaterial
```

--------------------------------

### Render View Setup Functions (Facepunch)

Source: https://wiki.facepunch.com/gmod/WEAPON%3ATakeSecondaryAmmo~diff%3A565038

Function to get the view setup.

```lua
GetViewSetup()
```

--------------------------------

### CEffectData: Get Start Position

Source: https://wiki.facepunch.com/gmod/VMatrix%3AGetInverse~history

Retrieves the start position associated with the effect data.

```Lua
local effectData = CEffectData()
local startPos = effectData:GetStart() -- Returns a Vector object
```

--------------------------------

### Get CEffectData Start Point

Source: https://wiki.facepunch.com/gmod/Structures/SequenceInfo~history

Retrieves the starting point of a projectile or trace that generated the effect.

```lua
CEffectData:GetStart()
```

--------------------------------

### AI Schedule and Task Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A526509

Functions for managing AI behavior, specifically creating new AI schedules and tasks, which define sequences of actions for AI entities.

```lua
-- Create a New AI Schedule
local schedule = ai_schedule.New() -- Creates a new, empty AI schedule

-- Create a New AI Task
local task = ai_task.New() -- Creates a new, empty AI task
```

--------------------------------

### Entity Lifecycle and Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519166

Functions for managing the lifecycle of entities, including spawning, removing, and respawning.

```lua
GibBreakClient()
GibBreakServer()
InitializeAsClientEntity()
InstallDataTable()
InvalidateBoneCache()
IsDormant()
IsInWorld()
IsLagCompensated()
IsMarkedForDeletion()
IsNextBot()
IsNPC()
IsPlayer()
IsRagdoll()
IsScripted()
IsSequenceFinished()
IsSolid()
IsValid()
IsValidLayer()
IsVehicle()
IsWeapon()
IsWidget()
IsWorld()
MakePhysicsObjectAShadow()
MarkShadowAsDirty()
PhysicsDestroy()
PhysicsFromMesh()
PhysicsInit()
PhysicsInitBox()
PhysicsInitConvex()
PhysicsInitMultiConvex()
PhysicsInitShadow()
PhysicsInitSphere()
PhysicsInitStatic()
PhysWake()
PlayScene()
PrecacheGibs()
RagdollSolve()
RagdollStopControlling()
RagdollUpdatePhysics()
Remove()
RemoveAllDecals()
RemoveAllGestures()
RemoveCallback()
RemoveCallOnRemove()
RemoveEffects()
RemoveEFlags()
RemoveFlags()
RemoveFromMotionController()
RemoveGesture()
RemoveInternalConstraint()
RemoveSolidFlags()
RemoveSpawnFlags()
ResetSequence()
ResetSequenceInfo()
Respawn()
RestartGesture()
RestoreNetworkVars()
SendViewModelMatchingSequence()
SetAbsVelocity()
SetAnimation()
SetAnimTime()
SetAttachment()
SetBloodColor()
SetBodygroup()
SetBodyGroups()
SetBoneController()
SetBoneMatrix()
SetBonePosition()
SetCollisionBounds()
SetCollisionBoundsWS()
SetCollisionGroup()
SetColor()
SetColor4Part()
SetCreator()
SetCustomCollisionCheck()
SetCycle()
SetDTAngle()
SetDTBool()
SetDTEntity()
SetDTFloat()
SetDTInt()
SetDTString()
SetDTVector()
SetElasticity()
SetEntity()
SetEyeTarget()
SetFlexScale()
SetFlexWeight()
SetFriction()
SetGravity()
SetGroundEntity()
SetHealth()
SetHitboxSet()
SetIK()
SetKeyValue()
SetLagCompensated()
SetLayerBlendIn()
SetLayerBlendOut()
SetLayerCycle()
SetLayerDuration()
SetLayerLooping()
SetLayerPlaybackRate()
SetLayerPriority()
SetLayerSequence()
SetLayerWeight()
SetLegacyTransform()
SetLightingOriginEntity()
SetLocalAngles()
SetLocalAngularVelocity()
SetLocalPos()
SetLocalVelocity()
SetLOD()
SetMaterial()
SetMaxHealth()
SetMaxYawSpeed()
SetModel()
SetModelName()
SetModelScale()
SetMoveCollide()
SetMoveParent()
SetMoveType()
SetName()
SetNetworkAngles()
SetNetworked2Angle()
SetNetworked2Bool()
SetNetworked2Entity()
SetNetworked2Float()
SetNetworked2Int()
SetNetworked2String()
SetNetworked2Var()
SetNetworked2VarProxy()
SetNetworked2Vector()
SetNetworkedAngle()
SetNetworkedBool()
SetNetworkedEntity()
SetNetworkedFloat()
SetNetworkedInt()
SetNetworkedNumber()
SetNetworkedString()
```

--------------------------------

### Properties API

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A526509

Functions for managing entity properties.

```APIDOC
## Properties API

### Description
Functions for interacting with entity properties.

### Endpoints
- `properties.List(entity)`: Lists all properties of an entity.
- `properties.Add(entity, key, value)`: Adds a property to an entity.
- `properties.CanBeTargeted(entity)`: Checks if an entity can be targeted.
- `properties.GetHovered()`: Gets the currently hovered entity.
- `properties.OnScreenClick(entity, button)`: Callback for when an entity is clicked on screen.
- `properties.OpenEntityMenu(entity)`: Opens the properties menu for an entity.
- `properties.Remove(entity, key)`: Removes a property from an entity.

```

--------------------------------

### Get CEffectData Start Position

Source: https://wiki.facepunch.com/gmod/Structures/Color~history

Retrieves the starting position vector from the CEffectData.

```lua
CEffectData:GetStart( )
```

--------------------------------

### Game Initialization and Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519490

Functions and events related to the initialization of game elements, map changes, and server management. Includes startup procedures and quit events.

```Lua
Initialize
KeyValue
OnRemove
OnRestore
server_spawn
host_quit
```

--------------------------------

### Get Effect Data Start Point: CEffectData.GetStart()

Source: https://wiki.facepunch.com/gmod/NEXTBOT%3AOnLeaveGround~history

Retrieves the starting position of a projectile or directed effect.

```Lua
effectData:GetStart()
```

--------------------------------

### Garry's Mod - Developer Reference: Pathfinding Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

Reference for functions related to pathfinding, specifically AddOriginToPVS.

```lua
-- AddOriginToPVS
-- Adds an origin to the Potentially Visible Set (PVS) for optimization.
```

--------------------------------

### Halo API

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Provides functions for managing halo effects, including adding and rendering.

```APIDOC
## Add

### Description
Adds a halo effect.

### Method
N/A

### Endpoint
N/A

## Render

### Description
Renders the halo effect.

### Method
N/A

### Endpoint
N/A

## RenderedEntity

### Description
Gets the entity associated with the halo effect.

### Method
N/A

### Endpoint
N/A
```

--------------------------------

### Get CEffectData Start Point - CEffectData.GetStart

Source: https://wiki.facepunch.com/gmod/IconEditor%3AUpdateEntity~edit

Retrieves the starting point Vector of the CEffectData.

```lua
CEffectData:GetStart()
```

--------------------------------

### ImageCheckBox State Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A561175

Functions for getting and setting the checked state and material of an ImageCheckBox.

```Lua
GetChecked
Set
SetChecked
SetMaterial
```

--------------------------------

### Navmesh Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A528523

Handles navigation mesh generation, loading, saving, and querying for pathfinding.

```APIDOC
## Navmesh Functions

### Description
Provides comprehensive functionality for working with navigation meshes, including generating walkable areas, creating navigation elements like ladders, loading and saving navmesh data, and querying for navigation areas and player spawn points.

### Endpoints
- `AddWalkableSeed`
- `BeginGeneration`
- `ClearWalkableSeeds`
- `CreateNavArea`
- `CreateNavLadder`
- `Find`
- `FindInBox`
- `GetAllNavAreas`
- `GetBlockedAreas`
- `GetEditCursorPosition`
- `GetGroundHeight`
- `GetMarkedArea`
- `GetMarkedLadder`
- `GetNavArea`
- `GetNavAreaByID`
- `GetNavAreaCount`
- `GetNavLadderByID`
- `GetNearestNavArea`
- `GetPlayerSpawnName`
- `IsGenerating`
- `IsLoaded`
- `Load`
- `Reset`
- `Save`
- `SetMarkedArea`
- `SetMarkedLadder`
- `SetPlayerSpawnName`
```

--------------------------------

### Garry's Mod Server Connection

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A561175

Functions for joining servers, requesting connections, and retrieving server information in Garry's Mod.

```Lua
GetServers( filter, callback )
JoinServer( ip, port, password, callback )
RequestConnectToServer( ip, port, password, callback )
```

--------------------------------

### Get CEffectData Start Position

Source: https://wiki.facepunch.com/gmod/IMaterial%3AGetInt~history

Retrieves the start position Vector from the CEffectData.

```Lua
CEffectData:GetStart( )
```

--------------------------------

### Schedule API

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A528523

This section outlines functions for scheduling tasks and managing task queues in Garry's Mod.

```APIDOC
## Schedule API

### Description
Provides functionality for creating and managing scheduled tasks within the game.

### Methods
- **AddTask**: Adds a new task to the schedule.
- **AddTaskEx**: Adds an extended task with more parameters.
- **EngTask**: Represents an engine-level task.
- **GetTask**: Retrieves a specific task from the schedule.
- **Init**: Initializes the scheduling system.
- **NumTasks**: Returns the number of tasks currently in the schedule.

```

--------------------------------

### Garry's Mod: Timer - Starting Timers

Source: https://wiki.facepunch.com/gmod/Gamemode_Creation~edit

Starts a timer that has been created but not yet started, or resumes a paused timer. Ensures timely execution of scheduled events.

```lua
timer.Start("MyTimer")
```

--------------------------------

### Setting Up Visual Studio for Binary Modules

Source: https://wiki.facepunch.com/gmod/Player%3AIsTimingOut~edit

This guide provides instructions on configuring Visual Studio for Garry's Mod binary module development. It covers setting up include paths, libraries, and build configurations.

```powershell
# Example: Modifying Visual Studio project settings via script
# This is a conceptual example, actual VS modification is complex.

# Assuming you have a .vcxproj file:
# $vcxprojPath = "./MyGmodModule.vcxproj"
# Invoke-Expression "devenv.exe $vcxprojPath /edit"

# Inside Visual Studio:
# 1. Right-click project -> Properties
# 2. Configuration Properties -> VC++ Directories
# 3. Add 'GarrysMod/garrysmod/include' to Include Directories
# 4. Add 'GarrysMod/garrysmod/bin' to Library Directories
# 5. Linker -> Input -> Additional Dependencies: Add 'interface.lib', 'tier0.lib' etc.

```

--------------------------------

### Killicon Module

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

Functions for managing kill icons.

```APIDOC
## Killicon Module

### Description
Functions for managing kill icons.

### Endpoints
- `killicon.Add(name, material)`
- `killicon.AddAlias(alias, original)`
- `killicon.AddFont(name, font)`
- `killicon.AddTexCoord(name, texCoord)`
- `killicon.Draw(x, y, w, h, name)`
- `killicon.Exists(name)`
- `killicon.GetSize(name)`
- `killicon.Render(name)`
```

--------------------------------

### Entity Lifecycle and Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517162

Functions for managing the lifecycle of entities, including spawning, removing, and respawning.

```lua
GibBreakClient()
GibBreakServer()
InitializeAsClientEntity()
InstallDataTable()
InvalidateBoneCache()
IsDormant()
IsInWorld()
IsLagCompensated()
IsMarkedForDeletion()
IsNextBot()
IsNPC()
IsPlayer()
IsRagdoll()
IsScripted()
IsSequenceFinished()
IsSolid()
IsValid()
IsValidLayer()
IsVehicle()
IsWeapon()
IsWidget()
IsWorld()
MakePhysicsObjectAShadow()
MarkShadowAsDirty()
PhysicsDestroy()
PhysicsFromMesh()
PhysicsInit()
PhysicsInitBox()
PhysicsInitConvex()
PhysicsInitMultiConvex()
PhysicsInitShadow()
PhysicsInitSphere()
PhysicsInitStatic()
PhysWake()
PlayScene()
PrecacheGibs()
RagdollSolve()
RagdollStopControlling()
RagdollUpdatePhysics()
Remove()
RemoveAllDecals()
RemoveAllGestures()
RemoveCallback()
RemoveCallOnRemove()
RemoveEffects()
RemoveEFlags()
RemoveFlags()
RemoveFromMotionController()
RemoveGesture()
RemoveInternalConstraint()
RemoveSolidFlags()
RemoveSpawnFlags()
ResetSequence()
ResetSequenceInfo()
Respawn()
RestartGesture()
RestoreNetworkVars()
SendViewModelMatchingSequence()
SetAbsVelocity()
SetAnimation()
SetAnimTime()
SetAttachment()
SetBloodColor()
SetBodygroup()
SetBodyGroups()
SetBoneController()
SetBoneMatrix()
SetBonePosition()
SetCollisionBounds()
SetCollisionBoundsWS()
SetCollisionGroup()
SetColor()
SetColor4Part()
SetCreator()
SetCustomCollisionCheck()
SetCycle()
SetDTAngle()
SetDTBool()
SetDTEntity()
SetDTFloat()
SetDTInt()
SetDTString()
SetDTVector()
SetElasticity()
SetEntity()
SetEyeTarget()
SetFlexScale()
SetFlexWeight()
SetFriction()
SetGravity()
SetGroundEntity()
SetHealth()
SetHitboxSet()
SetIK()
SetKeyValue()
SetLagCompensated()
SetLayerBlendIn()
SetLayerBlendOut()
SetLayerCycle()
SetLayerDuration()
SetLayerLooping()
SetLayerPlaybackRate()
SetLayerPriority()
SetLayerSequence()
SetLayerWeight()
SetLegacyTransform()
SetLightingOriginEntity()
SetLocalAngles()
SetLocalAngularVelocity()
SetLocalPos()
SetLocalVelocity()
SetLOD()
SetMaterial()
SetMaxHealth()
SetMaxYawSpeed()
SetModel()
SetModelName()
SetModelScale()
SetMoveCollide()
SetMoveParent()
SetMoveType()
SetName()
SetNetworkAngles()
SetNetworked2Angle()
SetNetworked2Bool()
SetNetworked2Entity()
SetNetworked2Float()
SetNetworked2Int()
SetNetworked2String()
SetNetworked2Var()
SetNetworked2VarProxy()
SetNetworked2Vector()
SetNetworkedAngle()
SetNetworkedBool()
SetNetworkedEntity()
SetNetworkedFloat()
SetNetworkedInt()
SetNetworkedNumber()
SetNetworkedString()
```

--------------------------------

### Language Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A528523

Handles language-specific phrases and translations.

```APIDOC
## Language Functions

### Description
Provides functions for managing and retrieving localized phrases for the game.

### Endpoints
- `Add`
- `GetPhrase`
```

--------------------------------

### CEffectData Get Start Position

Source: https://wiki.facepunch.com/gmod/Entity%3AGetTable~history

Retrieves the start position Vector associated with a CEffectData object. This might be used for effects that have a defined start and end point.

```lua
CEffectData:GetStart()
-- Returns the start Vector associated with this effect data.
-- Relevant for effects that travel or have a defined start point.
```

--------------------------------

### Basic DFrame and DButton Creation

Source: https://wiki.facepunch.com/gmod/Introduction_To_Using_Derma~edit

Provides a foundational example of creating a DFrame and a DButton within Garry's Mod using the vgui library, setting their properties and a basic click action.

```lua
-- Create the base frame
local frame = vgui.Create( "DFrame" )
frame:SetSize( 200, 150 )
frame:Center()
frame:SetTitle( "Custom Paint Example" )
frame:MakePopup()

-- Create a standard DButton
local myButton = vgui.Create( "DButton", frame )
myButton:SetText( "Hover or Click Me" )
myButton:SetSize( 160, 40 )
myButton:SetPos( 20, 40 ) -- Position it inside the frame

-- Basic action
myButton.DoClick = function( btn )
  print( "Button Clicked!" )
end
```

--------------------------------

### UI: Get Start Height Functionality

Source: https://wiki.facepunch.com/gmod/Weapon%3ASendWeaponAnim~history

Retrieves the initial height of a collapsible category when collapsed. This function is used in `DCollapsibleCategory` to get its minimum height.

```Lua
GetStartHeight

```

--------------------------------

### Markup Module

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

Functions for text markup.

```APIDOC
## Markup Module

### Description
Functions for text markup.

### Endpoints
- `markup.Color(r, g, b, a)`
- `markup.Escape(text)`
- `markup.Parse(text)`
```

--------------------------------

### GMod Lua: Query Server List

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A552474

Initiates a query to find available game servers based on specified criteria.

```lua
serverlist.Query( filter, callback )
```

--------------------------------

### Rendering - Get Fog Distances

Source: https://wiki.facepunch.com/gmod/VMatrix%3ASetField~edit

Function to get the current fog start and end distances.

```lua
render.GetFogDistances()
```

--------------------------------

### Menu Module

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

Functions for menu operations.

```APIDOC
## Menu Module

### Description
Functions for menu operations.

### Endpoints
- `menu.RecordFrame()`
```

--------------------------------

### Rendering Information Retrieval (Garry's Mod Lua)

Source: https://wiki.facepunch.com/gmod/Entity%3ASetupBones~edit

Functions for retrieving information about the current rendering state, such as ambient light color, bloom textures, color modulation, DX level, fog settings, and screen effects. Also includes functions to get render targets and view setups.

```lua
render.GetAmbientLightColor()
render.GetBlend()
render.GetBloomTex0()
render.GetBloomTex1()
render.GetColorModulation()
render.GetDXLevel()
render.GetFogColor()
render.GetFogDistances()
render.GetFogMode()
render.GetFullScreenDepthTexture()
render.GetHDREnabled()
render.GetLightColor()
render.GetMoBlurTex0()
render.GetMoBlurTex1()
render.GetMorphTex0()
render.GetMorphTex1()
render.GetPowerOfTwoTexture()
render.GetRefractTexture()
render.GetRenderTarget()
render.GetResolvedFullFrameDepth()
render.GetScreenEffectTexture()
render.GetSmallTex0()
render.GetSmallTex1()
render.GetSuperFPTex()
render.GetSuperFPTex2()
render.GetSurfaceColor()
render.GetToneMappingScaleLinear()
render.GetViewSetup()
```

--------------------------------

### Rendering: Get Fog Distances

Source: https://wiki.facepunch.com/gmod/Panel%3AGetLineHeight~edit

Function to get the current fog start and end distances.

```lua
local fogStart, fogEnd = render.GetFogDistances()

```

--------------------------------

### ImageCheckBox State Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A528523

Functions for getting and setting the checked state and material of an ImageCheckBox.

```Lua
GetChecked
Set
SetChecked
SetMaterial
```

--------------------------------

### Garry's Mod Developer Guides - Server and Workshop

Source: https://wiki.facepunch.com/gmod/Schedule%3AInit~edit

This section covers guides related to server operation and Steam Workshop integration for Garry's Mod. It includes information on downloading and hosting dedicated servers, managing workshop addons, and writing content for the workshop.

```markdown
## Developer Guides - Server and Workshop

* Downloading and Hosting a Dedicated Server
* Downloading Game Content
* Linux Dedicated Server Hosting
* Loading Screen
* Mounting Content
* Server Operator Rules
* Serving Content
* Steam Game Server Accounts
* Workshop for Dedicated Servers

* Steam Workshop Rules
* Workshop Addon Creation
* Workshop Addon Updating
* Writing For Workshop

```

--------------------------------

### ImageCheckBox State Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A513972

Functions for getting and setting the checked state and material of an ImageCheckBox.

```Lua
GetChecked
Set
SetChecked
SetMaterial
```

--------------------------------

### ImageCheckBox State Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A554509

Functions for getting and setting the checked state and material of an ImageCheckBox.

```Lua
GetChecked
Set
SetChecked
SetMaterial
```

--------------------------------

### ImageCheckBox State Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519166

Functions for getting and setting the checked state and material of an ImageCheckBox.

```Lua
GetChecked
Set
SetChecked
SetMaterial
```

--------------------------------

### ImageCheckBox State Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

Functions for getting and setting the checked state and material of an ImageCheckBox.

```Lua
GetChecked
Set
SetChecked
SetMaterial
```

--------------------------------

### Notification System

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517162

Functions for managing in-game notifications.

```APIDOC
## Notification System

### Description
Provides functionality to manage in-game notifications, such as adding legacy notifications, progress updates, and dismissing notifications.

### Functions
- `notification.AddLegacy()`
- `notification.AddProgress()`
- `notification.Kill()`
```

--------------------------------

### ImageCheckBox State Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

Functions for getting and setting the checked state and material of an ImageCheckBox.

```Lua
GetChecked
Set
SetChecked
SetMaterial
```

--------------------------------

### ImageCheckBox State Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517283

Functions for getting and setting the checked state and material of an ImageCheckBox.

```Lua
GetChecked
Set
SetChecked
SetMaterial
```

--------------------------------

### GMod Lua: Get Scripted Entity Stored Value

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Retrieves a value stored within a scripted entity instance.

```lua
scripted_ents.GetStored( ent, key )
```

--------------------------------

### Package API

Source: https://wiki.facepunch.com/gmod/UGCPublishWindow%3ASetup~edit

Provides information about loaded packages and allows viewing all packages.

```APIDOC
## Package API

### Description
API for managing and querying loaded Lua packages.

### Methods
- `loaded`
- `seeall`
```

--------------------------------

### GMod Lua: Get Scripted Entity Member

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Retrieves a specific member (function or variable) from a scripted entity class.

```lua
scripted_ents.GetMember( className, memberName )
```

--------------------------------

### DTab Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A526509

Functions for managing DTab elements, including getting and setting panels and properties, and tab activation.

```Lua
GetPanel
GetPropertySheet
GetTabHeight
IsActive
SetPanel
SetPropertySheet
Setup
```

--------------------------------

### Garry's Mod Server Connection

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517161

Functions for joining servers, requesting connections, and retrieving server information in Garry's Mod.

```Lua
GetServers( filter, callback )
JoinServer( ip, port, password, callback )
RequestConnectToServer( ip, port, password, callback )
```

--------------------------------

### GMod Entity: GetBoneContents

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Gets the collision contents of a specific bone in the entity's skeleton. Used for physics interactions.

```Lua
Entity:GetBoneContents(boneName)
```

--------------------------------

### Net Module

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

Functions for network communication.

```APIDOC
## Net Module

### Description
Functions for network communication.

### Endpoints
- `net.ReadVars()`
- `net.Receivers(table)`
- `net.WriteVars(table)`
- `net.Abort()`
- `net.Broadcast(message)`
- `net.BytesLeft()`
- `net.BytesWritten()`
- `net.Incoming()`
- `net.ReadAngle()`
- `net.ReadBit()`
- `net.ReadBool()`
- `net.ReadColor()`
- `net.ReadData()`
- `net.ReadDouble()`
- `net.ReadEntity()`
- `net.ReadFloat()`
```

--------------------------------

### GMod Entity: GetAttachments

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Gets a list of all attachment points on the entity's model. Returns a table of attachment information.

```Lua
Entity:GetAttachments()
```

--------------------------------

### Garry's Mod Server Connection

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A552474

Functions for joining servers, requesting connections, and retrieving server information in Garry's Mod.

```Lua
GetServers( filter, callback )
JoinServer( ip, port, password, callback )
RequestConnectToServer( ip, port, password, callback )
```

--------------------------------

### Get DProperty_Float Decimals

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Retrieves the number of decimal places for a float property editor.

```lua
local decimals = DProperty_Float:GetDecimals()
```

--------------------------------

### Garry's Mod - Developer Reference: Server Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

Reference for server-related functions like CanAddServerToFavorites and CancelLoading.

```lua
-- CanAddServerToFavorites
-- Checks if a server can be added to the favorites list.

-- CancelLoading
-- Cancels the current loading process.
```

--------------------------------

### Setting Up Visual Studio for Binary Modules

Source: https://wiki.facepunch.com/gmod/Entity%3AGetBrushPlane~history

A guide on configuring Visual Studio for developing binary modules for Garry's Mod. This includes setting up include paths, library paths, and linker settings.

```text
Project Properties -> C/C++ -> General -> Additional Include Directories:
$(GMOD_SDK_PATH)\include

Project Properties -> Linker -> General -> Additional Library Directories:
$(GMOD_SDK_PATH)\lib
```

--------------------------------

### ImageCheckBox State Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A561175

Functions for getting and setting the checked state and material of an ImageCheckBox.

```Lua
GetChecked
Set
SetChecked
SetMaterial
```

--------------------------------

### Garry's Mod Initialization and Setup Functions

Source: https://wiki.facepunch.com/gmod/Panel%3AMoveTo~history

This lists essential functions for initializing and setting up game elements or systems in Garry's Mod. It includes functions for setup, initialization, and data table management.

```lua
Initialize()
SetupDataTables()
KeyValue()
SetWeaponHoldType()
```

--------------------------------

### GMod Entity: GetCallbacks

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A561175

Gets a list of all registered callbacks for the entity. Returns a table.

```Lua
Entity:GetCallbacks()
```

--------------------------------

### Complete UI Panel Example

Source: https://wiki.facepunch.com/gmod/Introduction_To_Using_Derma~edit

Combines the creation of a base panel, a label, and a button with its click functionality into a single, cohesive code block for a functional UI element.

```lua
-- Any functions explained in previous examples will not be commented for clarity
local myBasePanel = vgui.Create( "DPanel" )
myBasePanel:SetSize( 300, 150 )
myBasePanel:Center()
myBasePanel:SetPaintBackground( true )
myBasePanel:SetBackgroundColor( Color( 0, 0, 255, 255 ) )
myBasePanel:MakePopup()

local myTitleLabel = vgui.Create( "DLabel", myBasePanel )
myTitleLabel:SetText( "My Awesome Panel" )
myTitleLabel:SetPos( 10, 10 )
myTitleLabel:SizeToContents()
myTitleLabel:SetTextColor( color_white )

local myCloseButton = vgui.Create( "DButton", myBasePanel )
myCloseButton:SetText( "Close Me" )
myCloseButton:SetSize( 100, 30 )
local panelW, panelH = myBasePanel:GetSize()
myCloseButton:SetPos( panelW - 110, panelH - 40 )

myCloseButton.DoClick = function( theButton )
  print( "Close button clicked!" )
  myBasePanel:Remove()
end
```

--------------------------------

### GMod Entity: GetBonePosition

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A561175

Gets the world-space position of a specific bone. Returns a vector.

```Lua
Entity:GetBonePosition(boneName)
```

--------------------------------

### Markup Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A528523

Handles text formatting and markup parsing for rich text display.

```APIDOC
## Markup Functions

### Description
Functions for controlling text color and parsing markup tags for rich text formatting.

### Endpoints
- `Color`
- `Escape`
- `Parse`
```

--------------------------------

### GMod Entity: GetBoneName

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A561175

Gets the name of a bone by its index. Used for referencing bones.

```Lua
Entity:GetBoneName(boneIndex)
```

--------------------------------

### Setting Up Visual Studio for Binary Modules

Source: https://wiki.facepunch.com/gmod/IMesh%3ADraw~history

This guide provides instructions on configuring Visual Studio for the development of Garry's Mod binary modules. It covers project setup, include directories, and library linking.

```visualstudio
// Visual Studio Project Configuration (Conceptual)

// 1. Create a new DLL project.
// 2. Configure Project Properties:
//    a. C/C++ -> General -> Additional Include Directories:
//       - Add the path to Garry's Mod SDK headers (e.g., "$(SolutionDir)sdk/include")
//       - Add the path to the C++ standard library headers.
//    b. Linker -> General -> Additional Library Directories:
//       - Add the path to Garry's Mod SDK libraries (e.g., "$(SolutionDir)sdk/lib")
//    c. Linker -> Input -> Additional Dependencies:
//       - Add necessary Garry's Mod libraries (e.g., "gmod_base.lib")
//    d. C/C++ -> Precompiled Headers:
//       - Configure as needed (e.g., "Not Using Precompiled Headers" for simplicity).
// 3. Add source files (.cpp, .h) to the project.
// 4. Implement the module's entry point (e.g., GMOD_MODULE_OPEN, GMOD_MODULE_CLOSE).
// 5. Build the project to generate the DLL file.
```

--------------------------------

### Menubar Module

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

Functions for menu bar operations.

```APIDOC
## Menubar Module

### Description
Functions for menu bar operations.

### Endpoints
- `menubar.Init()`
- `menubar.IsParent(menuName)`
- `menubar.ParentTo(menuName)`
```

--------------------------------

### Garry's Mod Server Connection

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517162

Functions for joining servers, requesting connections, and retrieving server information in Garry's Mod.

```Lua
GetServers( filter, callback )
JoinServer( ip, port, password, callback )
RequestConnectToServer( ip, port, password, callback )
```

--------------------------------

### GMod Entity: GetBodygroupName

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A561175

Gets the name of a bodygroup by its index. Used for identifying bodygroups.

```Lua
Entity:GetBodygroupName(bodygroupIndex)
```

--------------------------------

### ImageCheckBox State Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A554509

Functions for getting and setting the checked state and material of an ImageCheckBox.

```Lua
GetChecked
Set
SetChecked
SetMaterial
```

--------------------------------

### Garry's Mod Server and Connection Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A561175

Functions for managing server connections, hostnames, and server logs in Garry's Mod.

```Lua
DoStopServers()
GetHostName()
GetServers( filter, callback )
JoinServer( ip, port, password, callback )
RequestConnectToServer( ip, port, password, callback )
ServerLog( message )
```

--------------------------------

### DFileBrowser: Setup and ShowFolder

Source: https://wiki.facepunch.com/gmod/GM%3AShowTeam~history

Functions for initializing and navigating the DFileBrowser. Setup configures the browser with base folders and file types, while ShowFolder displays the contents of a specified directory.

```Lua
-- Example usage:
DFileBrowser:Setup({BaseFolder = "garrysmod/models", FileTypes = {"*.mdl"}})
DFileBrowser:ShowFolder("weapons")
```

--------------------------------

### Entity Lifecycle and Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A526509

Functions for managing the lifecycle of entities, including spawning, removing, and respawning.

```lua
GibBreakClient()
GibBreakServer()
InitializeAsClientEntity()
InstallDataTable()
InvalidateBoneCache()
IsDormant()
IsInWorld()
IsLagCompensated()
IsMarkedForDeletion()
IsNextBot()
IsNPC()
IsPlayer()
IsRagdoll()
IsScripted()
IsSequenceFinished()
IsSolid()
IsValid()
IsValidLayer()
IsVehicle()
IsWeapon()
IsWidget()
IsWorld()
MakePhysicsObjectAShadow()
MarkShadowAsDirty()
PhysicsDestroy()
PhysicsFromMesh()
PhysicsInit()
PhysicsInitBox()
PhysicsInitConvex()
PhysicsInitMultiConvex()
PhysicsInitShadow()
PhysicsInitSphere()
PhysicsInitStatic()
PhysWake()
PlayScene()
PrecacheGibs()
RagdollSolve()
RagdollStopControlling()
RagdollUpdatePhysics()
Remove()
RemoveAllDecals()
RemoveAllGestures()
RemoveCallback()
RemoveCallOnRemove()
RemoveEffects()
RemoveEFlags()
RemoveFlags()
RemoveFromMotionController()
RemoveGesture()
RemoveInternalConstraint()
RemoveSolidFlags()
RemoveSpawnFlags()
ResetSequence()
ResetSequenceInfo()
Respawn()
RestartGesture()
RestoreNetworkVars()
SendViewModelMatchingSequence()
SetAbsVelocity()
SetAnimation()
SetAnimTime()
SetAttachment()
SetBloodColor()
SetBodygroup()
SetBodyGroups()
SetBoneController()
SetBoneMatrix()
SetBonePosition()
SetCollisionBounds()
SetCollisionBoundsWS()
SetCollisionGroup()
SetColor()
SetColor4Part()
SetCreator()
SetCustomCollisionCheck()
SetCycle()
SetDTAngle()
SetDTBool()
SetDTEntity()
SetDTFloat()
SetDTInt()
SetDTString()
SetDTVector()
SetElasticity()
SetEntity()
SetEyeTarget()
SetFlexScale()
SetFlexWeight()
SetFriction()
SetGravity()
SetGroundEntity()
SetHealth()
SetHitboxSet()
SetIK()
SetKeyValue()
SetLagCompensated()
SetLayerBlendIn()
SetLayerBlendOut()
SetLayerCycle()
SetLayerDuration()
SetLayerLooping()
SetLayerPlaybackRate()
SetLayerPriority()
SetLayerSequence()
SetLayerWeight()
SetLegacyTransform()
SetLightingOriginEntity()
SetLocalAngles()
SetLocalAngularVelocity()
SetLocalPos()
SetLocalVelocity()
SetLOD()
SetMaterial()
SetMaxHealth()
SetMaxYawSpeed()
SetModel()
SetModelName()
SetModelScale()
SetMoveCollide()
SetMoveParent()
SetMoveType()
SetName()
SetNetworkAngles()
SetNetworked2Angle()
SetNetworked2Bool()
SetNetworked2Entity()
SetNetworked2Float()
SetNetworked2Int()
SetNetworked2String()
SetNetworked2Var()
SetNetworked2VarProxy()
SetNetworked2Vector()
SetNetworkedAngle()
SetNetworkedBool()
SetNetworkedEntity()
SetNetworkedFloat()
SetNetworkedInt()
SetNetworkedNumber()
SetNetworkedString()
```

--------------------------------

### GMod Lua: Get Tool Menu from Spawnmenu

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A554509

Retrieves the menu structure and options for

--------------------------------

### Render Functions - Other

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A513972

Miscellaneous rendering functions, including setting scissor rectangles, managing shadows, and tone mapping.

```lua
Clear
ClearDepth
CopyTexture
CullMode
DepthRange
GetDXLevel
GetHDREnabled
GetToneMappingScaleLinear
RedownloadAllLightmaps
RenderFlashlights
RenderHUD
ResetToneMappingScale
SetGoalToneMappingScale
SetLightmapTexture
SetScissorRect
SetShadowColor
SetShadowDirection
SetShadowDistance
SetShadowsDisabled
```

--------------------------------

### GMod Entity: GetCallbacks

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A554509

Gets a list of all registered callbacks for the entity. Returns a table.

```Lua
Entity:GetCallbacks()
```

--------------------------------

### GWEN UI Hierarchy and Parent/Child Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A526509

Functions for managing the hierarchical structure of GWEN UI elements, including getting and setting parent/child relationships and iterating through children.

```Lua
GetParent()
HasParent()
GetChild()
GetChildren()
GetChildrenInRect()
GetChildPosition()
GetClosestChild()
IsOurChild()
GetNumLines()
GetClassName()
GetDock()
GWEN_SetDock()
GWEN_SetMargin()
GWEN_SetPosition()
GWEN_SetSize()
SetParent()
MoveAbove()
MoveBelow()
MoveLeftOf()
MoveRightOf()
MoveToBack()
MoveToBefore()
MoveToFront()
InvalidateChildren()
InvalidateParent()
HasChildren()
NumSelectedChildren()
GetSelectedChildren()
GetSelectedTextRange()
GetSelectionCanvas()
SetSelectionCanvas()
IsSelectionCanvas()
```

--------------------------------

### GMod Entity: GetBonePosition

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A554509

Gets the world-space position of a specific bone. Returns a vector.

```Lua
Entity:GetBonePosition(boneName)
```

--------------------------------

### GWEN UI Utility and Control Functions

Source: https://wiki.facepunch.com/gmod/Entity%3ASetupBones~edit

Miscellaneous utility functions for GWEN, including loading controls, executing code, managing focus, and interacting with the browser.

```Lua
Exec()
Find()
GetClassName()
GetHTMLMaterial()
GetDockMargin()
GetDockPadding()
GetFont()
GetHTMLMaterial()
GetSkin()
GetTable()
GetTooltip()
GetTooltipDelay()
GetTooltipPanel()
GetValidReceiverSlot()
GetValue()
GoBack()
GoForward()
GoToHistoryOffset()
GotoTextEnd()
GotoTextStart()
GWEN_SetCheckboxText()
GWEN_SetControlName()
GWEN_SetDock()
GWEN_SetHorizontalAlign()
GWEN_SetMargin()
GWEN_SetMax()
GWEN_SetMin()
GWEN_SetPosition()
GWEN_SetSize()
GWEN_SetText()
Hide()
InvalidateLayout()
IsLoading()
IsMarkedForDeletion()
IsPopup()
IsSelectable()
IsSelected()
IsWorldClicker()
LerpPositions()
LoadControlsFromFile()
LoadControlsFromString()
LoadGWENFile()
LoadGWENString()
LoadTGAImage()
LocalCursorPos()
LocalToScreen()
MoveToAfter()
NewAnimation()
NewObject()
NewObjectCallback()
OpenURL()
ParentToHUD()
Paste()
PositionLabel()
Prepare()
Queue()
RebuildSpawnIcon()
RebuildSpawnIconEx()
Refresh()
Remove()
ResetAllFades()
RunJavascript()
SaveUndoState()
ScreenToLocal()
SelectAll()
SelectAllOnFocus()
SelectAllText()
SelectNone()
SetAllowNonAsciiCharacters()
SetAnimationEnabled()
SetDrawOnTop()
SetFocusTopLevel()
SetHeight()
SetKeyBoardInputEnabled()
SetMinimumSize()
SetOpenLinksExternally()
SetPlayer()
SetRenderInScreenshots()
SetSelectable()
SetSelected()
SetSpawnIcon()
SetSteamID()
SetTabPosition()
SetTerm()
SetTextInset()
SetTextSelectionColors()
SetToFullHeight()
SetTooltip()
SetTooltipDelay()
SetTooltipPanel()
SetTooltipPanelOverride()
SetUnderlineFont()
SetURL()
SetVerticalScrollbarEnabled()
SetWide()
SetWidth()
SetWorldClicker()
SetX()
SetY()
SetZPos()
SizeTo()
SlideDown()
SlideUp()
Stop()
StopLoading()
ToggleSelection()
Undo()
UnselectAll()
```

--------------------------------

### Game State Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517162

Functions for initiating game processes and writing game-related data.

```APIDOC
## Game State Management

### Description
Functions to start game processes and write various data types, including angles, colors, entities, and vectors.

### Functions
- `Start()`
- `WriteAngle()`
- `WriteBit()`
- `WriteBool()`
- `WriteColor()`
- `WriteData()`
- `WriteDouble()`
- `WriteEntity()`
- `WriteFloat()`
- `WriteInt()`
- `WriteMatrix()`
- `WriteNormal()`
- `WritePlayer()`
- `WriteString()`
- `WriteTable()`
- `WriteType()`
- `WriteUInt()`
- `WriteUInt64()`
- `WriteVector()`
```

--------------------------------

### GMod Entity: GetBoneName

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A554509

Gets the name of a bone by its index. Used for referencing bones.

```Lua
Entity:GetBoneName(boneIndex)
```

--------------------------------

### GMod Entity: SetupUI

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517283

Initializes or sets up the UI elements associated with an entity. This function is crucial for creating interactive elements or displays for entities in the game. It often takes a table of UI configurations.

```lua
function ENTITY:SetupUI( configTable )
end
```

--------------------------------

### GMod Entity: GetBodygroupName

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A554509

Gets the name of a bodygroup by its index. Used for identifying bodygroups.

```Lua
Entity:GetBodygroupName(bodygroupIndex)
```

--------------------------------

### ImageCheckBox State Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A552474

Functions for getting and setting the checked state and material of an ImageCheckBox.

```Lua
GetChecked
Set
SetChecked
SetMaterial
```

--------------------------------

### Initialization and State Management

Source: https://wiki.facepunch.com/gmod/PhysObj%3AGetRotDamping~history

Functions for starting processes and managing the overall state of the system.

```APIDOC
## Initialization and State Functions

### Description
Functions used to initiate processes and manage the state of various system components.

### Functions
- Start
```

--------------------------------

### Halo Module

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

Functions for handling Halo-related entities and rendering.

```APIDOC
## Halo Module

### Description
Functions for handling Halo-related entities and rendering.

### Endpoints
- `halo.Add(entity)`
- `halo.Render(entity)`
- `halo.RenderedEntity(entity)`
```

--------------------------------

### GMod Lua: Get Tool Menu from Spawnmenu

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A552474

Retrieves the menu structure and options for

--------------------------------

### Permissions Module

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A552474

Functions for managing permissions.

```APIDOC
## permissions.AskToConnect

### Description
Asks for permission to connect.

### Method
N/A

### Endpoint
N/A

## permissions.Connect

### Description
Connects with granted permissions.

### Method
N/A

### Endpoint
N/A

## permissions.EnableVoiceChat

### Description
Enables voice chat permissions.

### Method
N/A

### Endpoint
N/A

## permissions.GetAll

### Description
Retrieves all permissions.

### Method
N/A

### Endpoint
N/A

## permissions.Grant

### Description
Grants a permission.

### Method
N/A

### Endpoint
N/A

## permissions.IsGranted

### Description
Checks if a permission is granted.

### Method
N/A

### Endpoint
N/A

## permissions.Revoke

### Description
Revokes a permission.

### Method
N/A

### Endpoint
N/A
```

--------------------------------

### Binary Module Creation with Premake

Source: https://wiki.facepunch.com/gmod/Entity%3AGetBrushPlane~history

Instructions for creating binary modules using Premake, another build configuration tool. This covers setting up the Premake script to generate build files for your module.

```lua
workspace "MyGmodModule"

    configurations { "Debug", "Release" }

    project "MyModule"
        kind "SharedLib"
        language "C++"
        cppdialect "C++17"
        targetdir "bin/%{cfg.buildcfg}"

        files { "my_module.cpp" }
        links { "GMOD" }
```

--------------------------------

### GMod Entity: GetCallbacks

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A552474

Gets a list of all registered callbacks for the entity. Returns a table.

```Lua
Entity:GetCallbacks()
```

--------------------------------

### GMod Entity: GetBonePosition

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A552474

Gets the world-space position of a specific bone. Returns a vector.

```Lua
Entity:GetBonePosition(boneName)
```

--------------------------------

### Create and Style a Base Panel

Source: https://wiki.facepunch.com/gmod/Introduction_To_Using_Derma~edit

Demonstrates the creation of a basic DPanel, setting its size, position, background color, and making it a popup window. This serves as a foundation for adding other UI elements.

```lua
local myBasePanel = vgui.Create( "DPanel" )
myBasePanel:SetSize( 300, 150 )
myBasePanel:Center()
myBasePanel:SetPaintBackground( true )
myBasePanel:SetBackgroundColor( Color( 0, 0, 255, 255 ) )
myBasePanel:MakePopup()
```

--------------------------------

### GMod Entity: GetBoneName

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A552474

Gets the name of a bone by its index. Used for referencing bones.

```Lua
Entity:GetBoneName(boneIndex)
```

--------------------------------

### Untitled

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

No description

--------------------------------

### Entity Input and Output

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519490

Functions for handling entity inputs and outputs, allowing for event-driven interactions.

```lua
Input()
Output()
```

--------------------------------

### GMod Entity: GetBodygroupName

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A552474

Gets the name of a bodygroup by its index. Used for identifying bodygroups.

```Lua
Entity:GetBodygroupName(bodygroupIndex)
```

--------------------------------

### Add File to Resource

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517283

Adds a file to the game's resource system. This makes the file available for the game to load and use, such as models, textures, or sounds.

```lua
resource.AddFile( filePath )
```

--------------------------------

### DTab Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A526509

Functions for managing DTab elements, including getting and setting panels and properties, and tab activation.

```Lua
GetPanel
GetPropertySheet
GetTabHeight
IsActive
SetPanel
SetPropertySheet
Setup
```

--------------------------------

### DMenuOptionCVar API

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A552474

API for interacting with DMenuOptionCVar elements, including getting and setting ConVar values.

```APIDOC
## DMenuOptionCVar API

### Description
Provides methods to get and set Console Variables (ConVars) and their associated values within a menu option.

### Methods

- **GetConVar**
  - **Description:** Retrieves the ConVar associated with this option.
  - **Method:** GET
  - **Endpoint:** N/A (Method of a DMenuOptionCVar object)

- **GetValueOff**
  - **Description:** Gets the value when the option is in the 'off' state.
  - **Method:** GET
  - **Endpoint:** N/A (Method of a DMenuOptionCVar object)

- **GetValueOn**
  - **Description:** Gets the value when the option is in the 'on' state.
  - **Method:** GET
  - **Endpoint:** N/A (Method of a DMenuOptionCVar object)

- **SetConVar**
  - **Description:** Sets the ConVar for this option.
  - **Method:** SET
  - **Endpoint:** N/A (Method of a DMenuOptionCVar object)
  - **Parameters:**
    - **convar** (string) - The name of the ConVar to set.

- **SetValueOff**
  - **Description:** Sets the value for the 'off' state.
  - **Method:** SET
  - **Endpoint:** N/A (Method of a DMenuOptionCVar object)
  - **Parameters:**
    - **value** (any) - The value to set for the 'off' state.

- **SetValueOn**
  - **Description:** Sets the value for the 'on' state.
  - **Method:** SET
  - **Endpoint:** N/A (Method of a DMenuOptionCVar object)
  - **Parameters:**
    - **value** (any) - The value to set for the 'on' state.
```

--------------------------------

### ImageCheckBox State Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A526509

Functions for getting and setting the checked state and material of an ImageCheckBox.

```Lua
GetChecked
Set
SetChecked
SetMaterial
```

--------------------------------

### Utility Functions for Garry's Mod

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519166

A collection of general utility functions for various tasks like network string management, mathematical operations, data encoding/decoding, physics interactions, and file path manipulation.

```lua
function AddNetworkString( str ) end
function AimVector( ent ) end
function Base64Decode( str ) end
function Base64Encode( str ) end
function BlastDamage( pos, radius, damage, inflictor, attacker ) end
function BlastDamageInfo( info ) end
function Compress( data ) end
function CRC( data ) end
function DateStamp( format ) end
function Decal( decal, mins, maxs, angles, origin ) end
function DecalEx( decal, mins, maxs, angles, origin, ent ) end
function DecalMaterial( decal ) end
function Decompress( data ) end
function DistanceToLine( point, lineStart, lineEnd ) end
function Effect( effectName, startPos, startAngles ) end
function FilterText( text, filterType, entity ) end
function FullPathToRelative_Menu( path ) end
function GetActivityIDByName( model, animName ) end
function GetActivityNameByID( model, activity ) end
function GetAnimEventIDByName( model, eventName ) end
function GetAnimEventNameByID( model, eventID ) end
function GetModelInfo( model ) end
function GetModelMeshes( model ) end
function GetPData( ent, key, default ) end
function GetPixelVisibleHandle( pos ) end
function GetPlayerTrace( ply ) end
function GetSunInfo(  ) end
function GetSurfaceData( index ) end
function GetSurfaceIndex( name ) end
function GetSurfacePropName( index ) end
function GetUserGroups( ply ) end
function IntersectRayWithOBB( rayStart, rayDelta, obbMin, obbMax, obbOrigin, obbAngles ) end
function IntersectRayWithPlane( rayStart, rayDelta, planeOrigin, planeNormal ) end
function IntersectRayWithSphere( rayStart, rayDelta, sphereOrigin, sphereRadius ) end
function IsBinaryModuleInstalled( name ) end
function IsBoxIntersectingSphere( mins, maxs, sphereOrigin, sphereRadius ) end
function IsInWorld( pos ) end
function IsModelLoaded( model ) end
function IsOBBIntersectingOBB( obb1Min, obb1Max, obb1Origin, obb1Angles, obb2Min, obb2Max, obb2Origin, obb2Angles ) end
function IsPointInCone( point, coneOrigin, coneDirection, coneAngle ) end
function IsRayIntersectingRay( ray1Start, ray1Delta, ray2Start, ray2Delta ) end
function IsSkyboxVisibleFromPoint( pos ) end
function IsSphereIntersectingCone( sphereOrigin, sphereRadius, coneOrigin, coneDirection, coneAngle ) end
function IsSphereIntersectingSphere( sphere1Origin, sphere1Radius, sphere2Origin, sphere2Radius ) end
function IsValidModel( model ) end
function IsValidPhysicsObject( phys ) end
function IsValidProp( ent ) end
function IsValidRagdoll( ragdoll ) end
function JSONToTable( jsonString ) end
function KeyValuesToTable( kvString ) end
function KeyValuesToTablePreserveOrder( kvString ) end
function LocalToWorld( localPos, localAng ) end
function MD5( data ) end
function NetworkIDToString( netID ) end
function NetworkStringToID( netString ) end
function NiceFloat( num, format, minDigits, maxDigits ) end
function ParticleTracer( effectName, startPos, endPos, attachmentName ) end
function ParticleTracerEx( effectName, startPos, endPos, attachmentName, attachToEntity ) end
function PixelVisible( pos, ent ) end
function PointContents( pos ) end
function PrecacheModel( model ) end
function PrecacheSound( sound ) end
function QuickTrace( start, endPos, ignoreEnt ) end
function RelativePathToFull_Menu( path ) end
function RelativePathToGMA_Menu( path ) end
function RemoveDecalsAt( pos, radius ) end
function RemovePData( ent, key ) end
function ScreenShake( intensity, duration, falloff, radius ) end
function SetPData( ent, key, value ) end
function SHA1( data ) end
function SHA256( data ) end
function SharedRandom( min, max, seed ) end
function SpriteTrail( ent, attachmentName, color, life, scale, bend, alpha ) end
function Stack(  ) end
function SteamIDFrom64( id64 ) end
function SteamIDTo64( steamID ) end
function StringToType( str ) end
function TableToJSON( tbl ) end
function TableToKeyValues( tbl ) end
function Timer( name ) end
function TimerCycle( name, time, reps, callback ) end
function tobool( val ) end
function TraceEntity( start, endPos, ignoreEnt ) end
function TraceEntityHull( start, endPos, mins, maxs, ignoreEnt ) end
function TraceHull( start, endPos, mins, maxs, ignoreEnt ) end
function TraceLine( start, endPos, ignoreEnt ) end
function TypeToString( type ) end
function worldpicker.Active(  ) end
function worldpicker.Finish(  ) end
function worldpicker.Start(  ) end
```

--------------------------------

### ImageCheckBox State Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A526509

Functions for getting and setting the checked state and material of an ImageCheckBox.

```Lua
GetChecked
Set
SetChecked
SetMaterial
```

--------------------------------

### Garry's Mod Dedicated Server Startup Example with Workshop

Source: https://wiki.facepunch.com/gmod/Workshop_for_Dedicated_Servers~edit

This example demonstrates a complete server startup command for a Garry's Mod dedicated server. It includes setting the maximum players, enabling the console, specifying a workshop collection, setting the gamemode, and loading a map.

```bash
srcds.exe +maxplayers 20 -console +host_workshop_collection 157384458 +gamemode zombiesurvival +map zs_cleanoffice_v2
```

--------------------------------

### ImageCheckBox State Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A526509

Functions for getting and setting the checked state and material of an ImageCheckBox.

```Lua
GetChecked
Set
SetChecked
SetMaterial
```

--------------------------------

### GMod Lua: Get Tool Menu from Spawnmenu

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A526509

Retrieves the menu structure and options for

--------------------------------

### Garry's Mod - Developer Reference: Addon Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

Reference for functions related to addon management, such as AddonMaterial and AddOriginToPVS.

```lua
-- AddonMaterial
-- Loads a material associated with an addon.

-- AddOriginToPVS
-- Adds an origin to the potentially visible set (PVS) for optimization.
```

--------------------------------

### Garry's Mod Lua: Auto-running Script Directories

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A513972

These are the standard directory paths within a Garry's Mod installation where Lua scripts can be placed to automatically execute on server or client startup. Shared scripts load on both, client scripts only on the client, and server scripts only on the server.

```paths
C:\Program Files\Steam\steamapps\common\garrysmod\garrysmod\lua\autorun
```

```paths
C:\Program Files\Steam\steamapps\common\garrysmod\garrysmod\lua\autorun\client
```

```paths
C:\Program Files\Steam\steamapps\common\garrysmod\garrysmod\lua\autorun\server
```

--------------------------------

### Garry's Mod Server Connection

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519490

Functions for joining servers, requesting connections, and retrieving server information in Garry's Mod.

```Lua
GetServers( filter, callback )
JoinServer( ip, port, password, callback )
RequestConnectToServer( ip, port, password, callback )
```

--------------------------------

### GMod Lua: Get Tool Menu from Spawnmenu

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A528523

Retrieves the menu structure and options for

--------------------------------

### DTab Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A513972

Functions for managing DTab elements, including getting and setting panels and properties, and tab activation.

```Lua
GetPanel
GetPropertySheet
GetTabHeight
IsActive
SetPanel
SetPropertySheet
Setup
```

--------------------------------

### Render Functions - Other

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A526509

Miscellaneous rendering functions, including setting scissor rectangles, managing shadows, and tone mapping.

```lua
Clear
ClearDepth
CopyTexture
CullMode
DepthRange
GetDXLevel
GetHDREnabled
GetToneMappingScaleLinear
RedownloadAllLightmaps
RenderFlashlights
RenderHUD
ResetToneMappingScale
SetGoalToneMappingScale
SetLightmapTexture
SetScissorRect
SetShadowColor
SetShadowDirection
SetShadowDistance
SetShadowsDisabled
```

--------------------------------

### GMod Entity: GetCallbacks

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A528523

Gets a list of all registered callbacks for the entity. Returns a table.

```Lua
Entity:GetCallbacks()
```

--------------------------------

### Basic UI Element Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517161

Provides fundamental functions for UI elements like setting handles and materials.

```lua
SetHandle(handle)
-- Sets the handle for the UI element.

SetMaterial(material)
-- Sets the material for the UI element.

SetRotation(angle)
-- Sets the rotation angle for the UI element.

```

--------------------------------

### GMod Entity: GetBonePosition

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A528523

Gets the world-space position of a specific bone. Returns a vector.

```Lua
Entity:GetBonePosition(boneName)
```

--------------------------------

### GMod Entity: GetBoneName

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A528523

Gets the name of a bone by its index. Used for referencing bones.

```Lua
Entity:GetBoneName(boneIndex)
```

--------------------------------

### GMod Entity: GetBodygroupName

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A528523

Gets the name of a bodygroup by its index. Used for identifying bodygroups.

```Lua
Entity:GetBodygroupName(bodygroupIndex)
```

--------------------------------

### OS API

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A528523

Functions for accessing operating system time information.

```APIDOC
## OS API

### Description
Provides access to operating system time functions, including getting the current clock time, date, and calculating time differences.

### Endpoints
- **os.clock**: Returns the current CPU time used by the program.
- **os.date**: Returns the current date and time formatted as a string.
- **os.difftime**: Calculates the difference between two time values.
- **os.time**: Returns the current calendar time as a number.
```

--------------------------------

### ImageCheckBox State Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519490

Functions for getting and setting the checked state and material of an ImageCheckBox.

```Lua
GetChecked
Set
SetChecked
SetMaterial
```

--------------------------------

### Render Functions - Other

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A554509

Miscellaneous rendering functions, including setting scissor rectangles, managing shadows, and tone mapping.

```lua
Clear
ClearDepth
CopyTexture
CullMode
DepthRange
GetDXLevel
GetHDREnabled
GetToneMappingScaleLinear
RedownloadAllLightmaps
RenderFlashlights
RenderHUD
ResetToneMappingScale
SetGoalToneMappingScale
SetLightmapTexture
SetScissorRect
SetShadowColor
SetShadowDirection
SetShadowDistance
SetShadowsDisabled
```

--------------------------------

### PhysEnv Module

Source: https://wiki.facepunch.com/gmod/Player%3AStartSprinting~edit

Manages physics environment settings.

```APIDOC
## PhysEnv Module

### Description
Provides control over the physics environment, including gravity, air density, and performance.

### Methods
- AddSurfaceData
- GetAirDensity
- GetGravity
- GetLastSimulationTime
- GetPerformanceSettings
- GetPhysicsPaused
- SetAirDensity
- SetGravity
- SetPerformanceSettings
- SetPhysicsPaused
```

--------------------------------

### GMod Lua: Get Tool Menu from Spawnmenu

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519490

Retrieves the menu structure and options for

--------------------------------

### GMod Entity: GetCallbacks

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519490

Gets a list of all registered callbacks for the entity. Returns a table.

```Lua
Entity:GetCallbacks()
```

--------------------------------

### Weapon Initialization and Data: Initialize, SetupDataTables, KeyValue

Source: https://wiki.facepunch.com/gmod/IGModAudioChannel%3AGetPan~history

Core functions for initializing weapon scripts, setting up data tables for network synchronization, and handling KeyValue pairs for configuration.

```Lua
Initialize()
SetupDataTables()
KeyValue()
```

--------------------------------

### Garry's Mod Server Connection

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

Functions for joining servers, requesting connections, and retrieving server information in Garry's Mod.

```Lua
GetServers( filter, callback )
JoinServer( ip, port, password, callback )
RequestConnectToServer( ip, port, password, callback )
```

--------------------------------

### GMod Entity: GetBonePosition

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519490

Gets the world-space position of a specific bone. Returns a vector.

```Lua
Entity:GetBonePosition(boneName)
```

--------------------------------

### GMod Entity: GetBoneName

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519490

Gets the name of a bone by its index. Used for referencing bones.

```Lua
Entity:GetBoneName(boneIndex)
```

--------------------------------

### Garry's Mod Server Connection

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A513972

Functions for joining servers, requesting connections, and retrieving server information in Garry's Mod.

```Lua
GetServers( filter, callback )
JoinServer( ip, port, password, callback )
RequestConnectToServer( ip, port, password, callback )
```

--------------------------------

### Render Functions - Other

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A552474

Miscellaneous rendering functions, including setting scissor rectangles, managing shadows, and tone mapping.

```lua
Clear
ClearDepth
CopyTexture
CullMode
DepthRange
GetDXLevel
GetHDREnabled
GetToneMappingScaleLinear
RedownloadAllLightmaps
RenderFlashlights
RenderHUD
ResetToneMappingScale
SetGoalToneMappingScale
SetLightmapTexture
SetScissorRect
SetShadowColor
SetShadowDirection
SetShadowDistance
SetShadowsDisabled
```

--------------------------------

### Workshop File Management in Lua

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A526509

Functions for interacting with Garry's Mod Workshop files, including fetching subscribed items, publishing content, and retrieving user information. Essential for addon distribution.

```lua
-- Workshop file management
-- Example: Fetching subscribed workshop items
WorkshopFileBase.FetchSubscribed()

-- Example: Publishing a workshop file (requires specific parameters)
-- WorkshopFileBase.Publish(filePath, title, description, tags)
```

--------------------------------

### GMod Entity: GetBodygroupName

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519490

Gets the name of a bodygroup by its index. Used for identifying bodygroups.

```Lua
Entity:GetBodygroupName(bodygroupIndex)
```

--------------------------------

### NumPad Control Input

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519490

Functions for getting and setting values and labels for a NumPad control.

```Lua
CtrlNumPad.GetValue1
CtrlNumPad.GetValue2
CtrlNumPad.SetConVar1
CtrlNumPad.SetConVar2
CtrlNumPad.SetLabel1
CtrlNumPad.SetLabel2
```

--------------------------------

### Entity Input and Output

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A552474

Functions for handling entity inputs and outputs, allowing for event-driven interactions.

```lua
Input()
Output()
```

--------------------------------

### ImageCheckBox State Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517162

Functions for getting and setting the checked state and material of an ImageCheckBox.

```Lua
GetChecked
Set
SetChecked
SetMaterial
```

--------------------------------

### Garry's Mod Server and Connection Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A554509

Functions for managing server connections, hostnames, and server logs in Garry's Mod.

```Lua
DoStopServers()
GetHostName()
GetServers( filter, callback )
JoinServer( ip, port, password, callback )
RequestConnectToServer( ip, port, password, callback )
ServerLog( message )
```

--------------------------------

### GMod Lua: Get Tool Menu from Spawnmenu

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517162

Retrieves the menu structure and options for

--------------------------------

### Entity Input and Output

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517283

Functions for handling entity inputs and outputs, allowing for event-driven interactions.

```lua
Input()
Output()
```

--------------------------------

### DTab Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A554509

Functions for managing DTab elements, including getting and setting panels and properties, and tab activation.

```Lua
GetPanel
GetPropertySheet
GetTabHeight
IsActive
SetPanel
SetPropertySheet
Setup
```

--------------------------------

### PhysEnv API

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A528523

Functions for interacting with the physics environment.

```APIDOC
## PhysEnv API

### Description
Provides functions to access and modify physics-related settings and properties within the game environment.

### Endpoints
- **physenv.AddSurfaceData**: Adds custom surface data.
- **physenv.GetAirDensity**: Gets the current air density.
- **physenv.GetGravity**: Gets the current gravity vector.
- **physenv.GetLastSimulationTime**: Gets the time of the last physics simulation.
- **physenv.GetPerformanceSettings**: Retrieves the current physics performance settings.
- **physenv.GetPhysicsPaused**: Checks if the physics simulation is paused.
- **physenv.SetAirDensity**: Sets the air density.
- **physenv.SetGravity**: Sets the gravity vector.
- **physenv.SetPerformanceSettings**: Sets the physics performance settings.
- **physenv.SetPhysicsPaused**: Pauses or unpauses the physics simulation.
```

--------------------------------

### GMod Entity: GetCallbacks

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517162

Gets a list of all registered callbacks for the entity. Returns a table.

```Lua
Entity:GetCallbacks()
```

--------------------------------

### GWEN UI Utility and Control Functions

Source: https://wiki.facepunch.com/gmod/GM%3ASetupMove~edit

Miscellaneous utility functions for GWEN, including loading controls, executing code, managing focus, and interacting with the browser.

```Lua
Exec()
Find()
GetClassName()
GetHTMLMaterial()
GetDockMargin()
GetDockPadding()
GetFont()
GetHTMLMaterial()
GetSkin()
GetTable()
GetTooltip()
GetTooltipDelay()
GetTooltipPanel()
GetValidReceiverSlot()
GetValue()
GoBack()
GoForward()
GoToHistoryOffset()
GotoTextEnd()
GotoTextStart()
GWEN_SetCheckboxText()
GWEN_SetControlName()
GWEN_SetDock()
GWEN_SetHorizontalAlign()
GWEN_SetMargin()
GWEN_SetMax()
GWEN_SetMin()
GWEN_SetPosition()
GWEN_SetSize()
GWEN_SetText()
Hide()
InvalidateLayout()
IsLoading()
IsMarkedForDeletion()
IsPopup()
IsSelectable()
IsSelected()
IsWorldClicker()
LerpPositions()
LoadControlsFromFile()
LoadControlsFromString()
LoadGWENFile()
LoadGWENString()
LoadTGAImage()
LocalCursorPos()
LocalToScreen()
MoveToAfter()
NewAnimation()
NewObject()
NewObjectCallback()
OpenURL()
ParentToHUD()
Paste()
PositionLabel()
Prepare()
Queue()
RebuildSpawnIcon()
RebuildSpawnIconEx()
Refresh()
Remove()
ResetAllFades()
RunJavascript()
SaveUndoState()
ScreenToLocal()
SelectAll()
SelectAllOnFocus()
SelectAllText()
SelectNone()
SetAllowNonAsciiCharacters()
SetAnimationEnabled()
SetDrawOnTop()
SetFocusTopLevel()
SetHeight()
SetKeyBoardInputEnabled()
SetMinimumSize()
SetOpenLinksExternally()
SetPlayer()
SetRenderInScreenshots()
SetSelectable()
SetSelected()
SetSpawnIcon()
SetSteamID()
SetTabPosition()
SetTerm()
SetTextInset()
SetTextSelectionColors()
SetToFullHeight()
SetTooltip()
SetTooltipDelay()
SetTooltipPanel()
SetTooltipPanelOverride()
SetUnderlineFont()
SetURL()
SetVerticalScrollbarEnabled()
SetWide()
SetWidth()
SetWorldClicker()
SetX()
SetY()
SetZPos()
SizeTo()
SlideDown()
SlideUp()
Stop()
StopLoading()
ToggleSelection()
Undo()
UnselectAll()
```

--------------------------------

### GMod Entity: GetBonePosition

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517162

Gets the world-space position of a specific bone. Returns a vector.

```Lua
Entity:GetBonePosition(boneName)
```

--------------------------------

### GMod Categories: Miscellaneous

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519490

Other categorized lists, including blocked commands and default palettes.

```lua
Blocked ConCommands
Default Lists
Default Palette
```

--------------------------------

### GMod Entity: GetBoneName

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517162

Gets the name of a bone by its index. Used for referencing bones.

```Lua
Entity:GetBoneName(boneIndex)
```

--------------------------------

### GMod Data Structures: Sound and Lighting

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517161

Data structures for sound emission, dynamic lights, and local lights.

```lua
DynamicLight
EmitSoundInfo
LocalLight
SoundData
SoundHintData
```

--------------------------------

### GMod Entity: GetBodygroupName

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517162

Gets the name of a bodygroup by its index. Used for identifying bodygroups.

```Lua
Entity:GetBodygroupName(bodygroupIndex)
```

--------------------------------

### Start API

Source: https://wiki.facepunch.com/gmod/Panel%3ASetTooltipPanelOverride~history

Initiates a process or action.

```APIDOC
## Start API

### Description
This function is used to initiate a process or action within the game environment.

### Methods
- **Start()**: Begins an operation.
```

--------------------------------

### GMod Lua: Get Tool Menu from Spawnmenu

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A513972

Retrieves the menu structure and options for

--------------------------------

### Entity - Get Friction

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A513972

Retrieves the friction coefficient of the entity. This affects how it slides against surfaces.

```Lua
entity:GetFriction()
```

--------------------------------

### Render Functions - Other

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517161

Miscellaneous rendering functions, including setting scissor rectangles, managing shadows, and tone mapping.

```lua
Clear
ClearDepth
CopyTexture
CullMode
DepthRange
GetDXLevel
GetHDREnabled
GetToneMappingScaleLinear
RedownloadAllLightmaps
RenderFlashlights
RenderHUD
ResetToneMappingScale
SetGoalToneMappingScale
SetLightmapTexture
SetScissorRect
SetShadowColor
SetShadowDirection
SetShadowDistance
SetShadowsDisabled
```

--------------------------------

### DTab Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519166

Functions for managing DTab elements, including getting and setting panels and properties, and tab activation.

```Lua
GetPanel
GetPropertySheet
GetTabHeight
IsActive
SetPanel
SetPropertySheet
Setup
```

--------------------------------

### Render Functions - Other

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517283

Miscellaneous rendering functions, including setting scissor rectangles, managing shadows, and tone mapping.

```lua
Clear
ClearDepth
CopyTexture
CullMode
DepthRange
GetDXLevel
GetHDREnabled
GetToneMappingScaleLinear
RedownloadAllLightmaps
RenderFlashlights
RenderHUD
ResetToneMappingScale
SetGoalToneMappingScale
SetLightmapTexture
SetScissorRect
SetShadowColor
SetShadowDirection
SetShadowDistance
SetShadowsDisabled
```

--------------------------------

### Entity - Get Elasticity

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A513972

Retrieves the elasticity (bounciness) of the entity. This affects how it reacts to collisions.

```Lua
entity:GetElasticity()
```

--------------------------------

### Entity - Get Friction

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

Retrieves the friction coefficient of the entity. This affects how it slides against surfaces.

```Lua
entity:GetFriction()
```

--------------------------------

### Garry's Mod Server Connection

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A554509

Functions for joining servers, requesting connections, and retrieving server information in Garry's Mod.

```Lua
GetServers( filter, callback )
JoinServer( ip, port, password, callback )
RequestConnectToServer( ip, port, password, callback )
```

--------------------------------

### Garry's Mod API - Entity Schedules and State Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A528523

Functions for managing entity schedules, including starting, finishing, and handling schedule-related events.

```Lua
-- Example: Perform an engine schedule
entity:DoingEngineSchedule(scheduleID)

-- Example: Handle engine schedule finish
function entity:EngineScheduleFinish(scheduleID)
  print("Engine schedule finished: " .. scheduleID)
end

-- Example: Create schedules internally
entity:CreateSchedulesInternal()
```

--------------------------------

### CNavArea Class Methods

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519490

Provides methods for interacting with navigation areas, including adding attributes, drawing, and managing connections.

```lua
-- Add attributes to the navigation area
CNavArea:AddAttributes( attributes )

-- Add a hiding spot to the navigation area
CNavArea:AddHidingSpot( spot )

-- Add the area to the closed list for pathfinding
CNavArea:AddToClosedList()

-- Add the area to the open list for pathfinding
CNavArea:AddToOpenList()

-- Clear the search lists (open and closed) for the area
CNavArea:ClearSearchLists()

-- Compute the height change between adjacent areas
CNavArea:ComputeAdjacentConnectionHeightChange( otherArea )

-- Compute the direction towards a target point
CNavArea:ComputeDirection( targetPos )

-- Compute the ground height change at a point
CNavArea:ComputeGroundHeightChange( pos )

-- Connect this area to another navigation area
CNavArea:ConnectTo( otherArea )

-- Check if a point is contained within the navigation area
CNavArea:Contains( pos )

-- Disconnect this area from another navigation area
CNavArea:Disconnect( otherArea )

-- Draw the navigation area
CNavArea:Draw()

-- Draw the hiding spots within the navigation area
CNavArea:DrawSpots()

```

--------------------------------

### Entity - Get Elasticity

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

Retrieves the elasticity (bounciness) of the entity. This affects how it reacts to collisions.

```Lua
entity:GetElasticity()
```

--------------------------------

### DTab Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517283

Functions for managing DTab elements, including getting and setting panels and properties, and tab activation.

```Lua
GetPanel
GetPropertySheet
GetTabHeight
IsActive
SetPanel
SetPropertySheet
Setup
```

--------------------------------

### Render Functions - Other

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A561175

Miscellaneous rendering functions, including setting scissor rectangles, managing shadows, and tone mapping.

```lua
Clear
ClearDepth
CopyTexture
CullMode
DepthRange
GetDXLevel
GetHDREnabled
GetToneMappingScaleLinear
RedownloadAllLightmaps
RenderFlashlights
RenderHUD
ResetToneMappingScale
SetGoalToneMappingScale
SetLightmapTexture
SetScissorRect
SetShadowColor
SetShadowDirection
SetShadowDistance
SetShadowsDisabled
```

--------------------------------

### Initialization and Start Functions

Source: https://wiki.facepunch.com/gmod/The_Context_Menu~edit

Functions related to starting and initializing processes.

```APIDOC
## Initialization and Start Functions

### Description
Functions to start processes or operations.

### Methods
- `Start`
```

--------------------------------

### ImageCheckBox State Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517161

Functions for getting and setting the checked state and material of an ImageCheckBox.

```Lua
GetChecked
Set
SetChecked
SetMaterial
```

--------------------------------

### GMod Lua: Get Tool Menu from Spawnmenu

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517161

Retrieves the menu structure and options for

--------------------------------

### Entity Input and Output

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517161

Functions for handling entity inputs and outputs, allowing for event-driven interactions.

```lua
Input()
Output()
```

--------------------------------

### GMod Entity: GetCallbacks

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517161

Gets a list of all registered callbacks for the entity. Returns a table.

```Lua
Entity:GetCallbacks()
```

--------------------------------

### GWEN UI Hierarchy and Parent/Child Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517283

Functions for managing the hierarchical structure of GWEN UI elements, including getting and setting parent/child relationships and iterating through children.

```Lua
GetParent()
HasParent()
GetChild()
GetChildren()
GetChildrenInRect()
GetChildPosition()
GetClosestChild()
IsOurChild()
GetNumLines()
GetClassName()
GetDock()
GWEN_SetDock()
GWEN_SetMargin()
GWEN_SetPosition()
GWEN_SetSize()
SetParent()
MoveAbove()
MoveBelow()
MoveLeftOf()
MoveRightOf()
MoveToBack()
MoveToBefore()
MoveToFront()
InvalidateChildren()
InvalidateParent()
HasChildren()
NumSelectedChildren()
GetSelectedChildren()
GetSelectedTextRange()
GetSelectionCanvas()
SetSelectionCanvas()
IsSelectionCanvas()
```

--------------------------------

### GMod Entity: GetBonePosition

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517161

Gets the world-space position of a specific bone. Returns a vector.

```Lua
Entity:GetBonePosition(boneName)
```

--------------------------------

### Start Function

Source: https://wiki.facepunch.com/gmod/Panel%3AOnBeginLoadingDocument~edit

Initiates a process or action.

```APIDOC
## Start Function

### Description
Initiates a process or action.

### Method
(Implied, likely a function call)

### Endpoint
N/A

### Parameters
None specified in the provided text.
```

--------------------------------

### GMod Entity: GetBoneName

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517161

Gets the name of a bone by its index. Used for referencing bones.

```Lua
Entity:GetBoneName(boneIndex)
```

--------------------------------

### Preset Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517162

Functions for managing game presets, including adding, removing, and renaming them.

```APIDOC
## Preset Management

### Description
Provides functionality to manage game presets, allowing creation, deletion, renaming, and checking for the existence of presets.

### Functions
- `presets.Add()`
- `presets.BadNameAlert()`
- `presets.Exists()`
- `presets.GetTable()`
- `presets.OverwritePresetPrompt()`
- `presets.Remove()`
- `presets.Rename()`
```

--------------------------------

### DTab Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

Functions for managing DTab elements, including getting and setting panels and properties, and tab activation.

```Lua
GetPanel
GetPropertySheet
GetTabHeight
IsActive
SetPanel
SetPropertySheet
Setup
```

--------------------------------

### Add File to Resource

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

Adds a file to the game's resource system. This makes the file available for the game to load and use, such as models, textures, or sounds.

```lua
resource.AddFile( filePath )
```

--------------------------------

### GMod Entity: GetBodygroupName

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517161

Gets the name of a bodygroup by its index. Used for identifying bodygroups.

```Lua
Entity:GetBodygroupName(bodygroupIndex)
```

--------------------------------

### Player Class Configuration

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517162

Functions for managing player classes, models, and animations.

```APIDOC
## Player Class Configuration

### Description
Manages player class definitions, including adding valid models and hands, registering new classes, and translating model names.

### Functions
- `player_manager.AddValidHands()`
- `player_manager.AddValidModel()`
- `player_manager.AllValidModels()`
- `player_manager.ClearPlayerClass()`
- `player_manager.GetPlayerClass()`
- `player_manager.GetPlayerClasses()`
- `player_manager.GetPlayerClassTable()`
- `player_manager.OnPlayerSpawn()`
- `player_manager.RegisterClass()`
- `player_manager.RunClass()`
- `player_manager.SetPlayerClass()`
- `player_manager.TranslatePlayerHands()`
- `player_manager.TranslatePlayerModel()`
- `player_manager.TranslateToPlayerModelName()`
```

--------------------------------

### DTab Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A552474

Functions for managing DTab elements, including getting and setting panels and properties, and tab activation.

```Lua
GetPanel
GetPropertySheet
GetTabHeight
IsActive
SetPanel
SetPropertySheet
Setup
```

--------------------------------

### DTab Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A554509

Functions for managing DTab elements, including getting and setting panels and properties, and tab activation.

```Lua
GetPanel
GetPropertySheet
GetTabHeight
IsActive
SetPanel
SetPropertySheet
Setup
```

--------------------------------

### GWEN UI Hierarchy and Parent/Child Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517161

Functions for managing the hierarchical structure of GWEN UI elements, including getting and setting parent/child relationships and iterating through children.

```Lua
GetParent()
HasParent()
GetChild()
GetChildren()
GetChildrenInRect()
GetChildPosition()
GetClosestChild()
IsOurChild()
GetNumLines()
GetClassName()
GetDock()
GWEN_SetDock()
GWEN_SetMargin()
GWEN_SetPosition()
GWEN_SetSize()
SetParent()
MoveAbove()
MoveBelow()
MoveLeftOf()
MoveRightOf()
MoveToBack()
MoveToBefore()
MoveToFront()
InvalidateChildren()
InvalidateParent()
HasChildren()
NumSelectedChildren()
GetSelectedChildren()
GetSelectedTextRange()
GetSelectionCanvas()
SetSelectionCanvas()
IsSelectionCanvas()
```

--------------------------------

### GMod Data Structures: Sound and Lighting

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A528523

Data structures for sound emission, dynamic lights, and local lights.

```lua
DynamicLight
EmitSoundInfo
LocalLight
SoundData
SoundHintData
```

--------------------------------

### GMod Lua: Get Tool Menu from Spawnmenu

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519166

Retrieves the menu structure and options for

--------------------------------

### Garry's Mod UI Elements

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A561175

Functions for creating and managing UI elements like labels and context menus in Garry's Mod.

```Lua
Label( text, parent )
CreateContextMenu( panel )
```

--------------------------------

### GMod Entity: GetCallbacks

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519166

Gets a list of all registered callbacks for the entity. Returns a table.

```Lua
Entity:GetCallbacks()
```

--------------------------------

### Console Command Registration and Execution

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A513972

Allows for the registration, removal, and execution of console commands. Also supports auto-completion for commands.

```lua
-- Example: Registering a new console command
concommand.Add("my_command", function(ply, cmd, args)
  print("My command executed!")
end)
```

```lua
-- Example: Running a console command
concommand.Run("sv_cheats", "1")
```

--------------------------------

### GMod Entity: GetBonePosition

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519166

Gets the world-space position of a specific bone. Returns a vector.

```Lua
Entity:GetBonePosition(boneName)
```

--------------------------------

### Startup and Writing Functions

Source: https://wiki.facepunch.com/gmod/~diff%3A544610

Functions for starting processes and writing data.

```APIDOC
## Start /api/start

### Description
Starts a process.

### Method
POST

### Endpoint
/api/start

## WriteAngle /api/write/angle

### Description
Writes an angle.

### Method
POST

### Endpoint
/api/write/angle

## WriteBit /api/write/bit

### Description
Writes a bit.

### Method
POST

### Endpoint
/api/write/bit

## WriteBool /api/write/bool

### Description
Writes a boolean value.

### Method
POST

### Endpoint
/api/write/bool

## WriteColor /api/write/color

### Description
Writes a color value.

### Method
POST

### Endpoint
/api/write/color

## WriteData /api/write/data

### Description
Writes raw data.

### Method
POST

### Endpoint
/api/write/data

## WriteDouble /api/write/double

### Description
Writes a double-precision floating-point number.

### Method
POST

### Endpoint
/api/write/double

## WriteEntity /api/write/entity

### Description
Writes an entity.

### Method
POST

### Endpoint
/api/write/entity

## WriteFloat /api/write/float

### Description
Writes a floating-point number.

### Method
POST

### Endpoint
/api/write/float

## WriteInt /api/write/int

### Description
Writes an integer.

### Method
POST

### Endpoint
/api/write/int

## WriteMatrix /api/write/matrix

### Description
Writes a matrix.

### Method
POST

### Endpoint
/api/write/matrix

## WriteNormal /api/write/normal

### Description
Writes a normal vector.

### Method
POST

### Endpoint
/api/write/normal

## WritePlayer /api/write/player

### Description
Writes player data.

### Method
POST

### Endpoint
/api/write/player

## WriteString /api/write/string

### Description
Writes a string.

### Method
POST

### Endpoint
/api/write/string

## WriteTable /api/write/table

### Description
Writes table data.

### Method
POST

### Endpoint
/api/write/table

## WriteType /api/write/type

### Description
Writes data type information.

### Method
POST

### Endpoint
/api/write/type

## WriteUInt /api/write/uint

### Description
Writes an unsigned integer.

### Method
POST

### Endpoint
/api/write/uint

## WriteUInt64 /api/write/uint64

### Description
Writes a 64-bit unsigned integer.

### Method
POST

### Endpoint
/api/write/uint64

## WriteVector /api/write/vector

### Description
Writes a vector.

### Method
POST

### Endpoint
/api/write/vector
```

--------------------------------

### GWEN UI Hierarchy and Parent/Child Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519166

Functions for managing the hierarchical structure of GWEN UI elements, including getting and setting parent/child relationships and iterating through children.

```Lua
GetParent()
HasParent()
GetChild()
GetChildren()
GetChildrenInRect()
GetChildPosition()
GetClosestChild()
IsOurChild()
GetNumLines()
GetClassName()
GetDock()
GWEN_SetDock()
GWEN_SetMargin()
GWEN_SetPosition()
GWEN_SetSize()
SetParent()
MoveAbove()
MoveBelow()
MoveLeftOf()
MoveRightOf()
MoveToBack()
MoveToBefore()
MoveToFront()
InvalidateChildren()
InvalidateParent()
HasChildren()
NumSelectedChildren()
GetSelectedChildren()
GetSelectedTextRange()
GetSelectionCanvas()
SetSelectionCanvas()
IsSelectionCanvas()
```

--------------------------------

### Hook Module

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

Functions for managing Lua hooks.

```APIDOC
## Hook Module

### Description
Functions for managing Lua hooks.

### Endpoints
- `hook.Add(hookName, id, callback)`
- `hook.Call(hookName, ...)`
- `hook.GetTable(hookName)`
- `hook.Remove(hookName, id)`
- `hook.Run(hookName, ...)`
```

--------------------------------

### DTab Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519166

Functions for managing DTab elements, including getting and setting panels and properties, and tab activation.

```Lua
GetPanel
GetPropertySheet
GetTabHeight
IsActive
SetPanel
SetPropertySheet
Setup
```

--------------------------------

### GMod Entity: GetBoneName

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519166

Gets the name of a bone by its index. Used for referencing bones.

```Lua
Entity:GetBoneName(boneIndex)
```

--------------------------------

### GWEN UI Hierarchy and Parent/Child Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519490

Functions for managing the hierarchical structure of GWEN UI elements, including getting and setting parent/child relationships and iterating through children.

```Lua
GetParent()
HasParent()
GetChild()
GetChildren()
GetChildrenInRect()
GetChildPosition()
GetClosestChild()
IsOurChild()
GetNumLines()
GetClassName()
GetDock()
GWEN_SetDock()
GWEN_SetMargin()
GWEN_SetPosition()
GWEN_SetSize()
SetParent()
MoveAbove()
MoveBelow()
MoveLeftOf()
MoveRightOf()
MoveToBack()
MoveToBefore()
MoveToFront()
InvalidateChildren()
InvalidateParent()
HasChildren()
NumSelectedChildren()
GetSelectedChildren()
GetSelectedTextRange()
GetSelectionCanvas()
SetSelectionCanvas()
IsSelectionCanvas()
```

--------------------------------

### GWEN UI Positioning and Sizing Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A526509

Functions to manage the position, size, and layout of GWEN UI elements. This includes setting absolute positions, relative positioning, and resizing.

```Lua
SetPos()
SetSize()
MoveTo()
MoveBy()
SizeTo()
SizeToContents()
SizeToContentsX()
SizeToContentsY()
StretchBottomTo()
StretchRightTo()
StretchToParent()
GetBounds()
GetPos()
GetSize()
GetX()
GetY()
SetWidth()
SetHeight()
SetTall()
SetWide()
GetTall()
GetWide()
```

--------------------------------

### GMod Entity: GetBodygroupName

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519166

Gets the name of a bodygroup by its index. Used for identifying bodygroups.

```Lua
Entity:GetBodygroupName(bodygroupIndex)
```

--------------------------------

### NPC Get Known Enemies

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519166

Retrieves a list of all enemies the NPC currently knows about.

```Lua
GetKnownEnemies( npc )
```

--------------------------------

### GWEN UI Hierarchy and Parent/Child Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A561175

Functions for managing the hierarchical structure of GWEN UI elements, including getting and setting parent/child relationships and iterating through children.

```Lua
GetParent()
HasParent()
GetChild()
GetChildren()
GetChildrenInRect()
GetChildPosition()
GetClosestChild()
IsOurChild()
GetNumLines()
GetClassName()
GetDock()
GWEN_SetDock()
GWEN_SetMargin()
GWEN_SetPosition()
GWEN_SetSize()
SetParent()
MoveAbove()
MoveBelow()
MoveLeftOf()
MoveRightOf()
MoveToBack()
MoveToBefore()
MoveToFront()
InvalidateChildren()
InvalidateParent()
HasChildren()
NumSelectedChildren()
GetSelectedChildren()
GetSelectedTextRange()
GetSelectionCanvas()
SetSelectionCanvas()
IsSelectionCanvas()
```

--------------------------------

### Entity Input and Output

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519166

Functions for handling entity inputs and outputs, allowing for event-driven interactions.

```lua
Input()
Output()
```

--------------------------------

### GMod Entity: GetCallbacks

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517283

Gets a list of all registered callbacks for the entity. Returns a table.

```Lua
Entity:GetCallbacks()
```

--------------------------------

### Menubar Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A528523

Manages menu bar initialization and parent-child relationships.

```APIDOC
## Menubar Functions

### Description
Functions for initializing menu bars and determining parent-child relationships between menu items.

### Endpoints
- `Init`
- `IsParent`
- `ParentTo`
```

--------------------------------

### GMod Entity: GetBonePosition

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517283

Gets the world-space position of a specific bone. Returns a vector.

```Lua
Entity:GetBonePosition(boneName)
```

--------------------------------

### GMod Entity: GetBoneName

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517283

Gets the name of a bone by its index. Used for referencing bones.

```Lua
Entity:GetBoneName(boneIndex)
```

--------------------------------

### GMod Entity: GetBodygroupName

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517283

Gets the name of a bodygroup by its index. Used for identifying bodygroups.

```Lua
Entity:GetBodygroupName(bodygroupIndex)
```

--------------------------------

### GWEN UI Utility and Control Functions

Source: https://wiki.facepunch.com/gmod/GM%3AStartCommand~edit

Miscellaneous utility functions for GWEN, including loading controls, executing code, managing focus, and interacting with the browser.

```Lua
Exec()
Find()
GetClassName()
GetHTMLMaterial()
GetDockMargin()
GetDockPadding()
GetFont()
GetHTMLMaterial()
GetSkin()
GetTable()
GetTooltip()
GetTooltipDelay()
GetTooltipPanel()
GetValidReceiverSlot()
GetValue()
GoBack()
GoForward()
GoToHistoryOffset()
GotoTextEnd()
GotoTextStart()
GWEN_SetCheckboxText()
GWEN_SetControlName()
GWEN_SetDock()
GWEN_SetHorizontalAlign()
GWEN_SetMargin()
GWEN_SetMax()
GWEN_SetMin()
GWEN_SetPosition()
GWEN_SetSize()
GWEN_SetText()
Hide()
InvalidateLayout()
IsLoading()
IsMarkedForDeletion()
IsPopup()
IsSelectable()
IsSelected()
IsWorldClicker()
LerpPositions()
LoadControlsFromFile()
LoadControlsFromString()
LoadGWENFile()
LoadGWENString()
LoadTGAImage()
LocalCursorPos()
LocalToScreen()
MoveToAfter()
NewAnimation()
NewObject()
NewObjectCallback()
OpenURL()
ParentToHUD()
Paste()
PositionLabel()
Prepare()
Queue()
RebuildSpawnIcon()
RebuildSpawnIconEx()
Refresh()
Remove()
ResetAllFades()
RunJavascript()
SaveUndoState()
ScreenToLocal()
SelectAll()
SelectAllOnFocus()
SelectAllText()
SelectNone()
SetAllowNonAsciiCharacters()
SetAnimationEnabled()
SetDrawOnTop()
SetFocusTopLevel()
SetHeight()
SetKeyBoardInputEnabled()
SetMinimumSize()
SetOpenLinksExternally()
SetPlayer()
SetRenderInScreenshots()
SetSelectable()
SetSelected()
SetSpawnIcon()
SetSteamID()
SetTabPosition()
SetTerm()
SetTextInset()
SetTextSelectionColors()
SetToFullHeight()
SetTooltip()
SetTooltipDelay()
SetTooltipPanel()
SetTooltipPanelOverride()
SetUnderlineFont()
SetURL()
SetVerticalScrollbarEnabled()
SetWide()
SetWidth()
SetWorldClicker()
SetX()
SetY()
SetZPos()
SizeTo()
SlideDown()
SlideUp()
Stop()
StopLoading()
ToggleSelection()
Undo()
UnselectAll()
```

--------------------------------

### Entity Input and Output

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517162

Functions for handling entity inputs and outputs, allowing for event-driven interactions.

```lua
Input()
Output()
```

--------------------------------

### GMod Categories: Rendering and Visuals

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519490

Categorized lists related to rendering, including 2D and 3D functions and hooks, materials, and shaders.

```lua
2D Rendering Functions
2D Rendering Hooks
3D Rendering Functions
3D Rendering Hooks
Material Flags
Post-Processing Materials
Render Hook Order
Shaders
```

--------------------------------

### CEffectData Get Start

Source: https://wiki.facepunch.com/gmod/Player%3AGetFriendStatus~edit

Retrieves the starting Vector (e.g., for a trace or projectile) associated with the CEffectData.

```lua
local effectData = CEffectData()
-- ... set effect data ...
local startVec = effectData:GetStart()
-- startVec is a Vector object
```

--------------------------------

### Get CEffectData Start Position

Source: https://wiki.facepunch.com/gmod/Writing_For_Workshop~history

Retrieves the start position Vector for an effect from CEffectData.

```lua
CEffectData.GetStart( data )
```

--------------------------------

### Player API

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A526509

Functions related to managing and retrieving player information.

```APIDOC
## Player API

### Description
Functions for interacting with players in Garry's Mod.

### Endpoints
- `player.CreateNextBot()`: Creates a new AI bot.
- `player.GetAll()`: Returns a table of all connected players.
- `player.GetBots()`: Returns a table of all connected AI bots.
- `player.GetByAccountID(accountID)`: Retrieves a player by their account ID.
- `player.GetByID(playerID)`: Retrieves a player by their server-assigned ID.
- `player.GetBySteamID(steamID)`: Retrieves a player by their SteamID.
- `player.GetBySteamID64(steamID64)`: Retrieves a player by their 64-bit SteamID.
- `player.GetByUniqueID(uniqueID)`: Retrieves a player by their unique server-assigned ID.
- `player.GetCount()`: Returns the total number of connected players.
- `player.GetCountConnecting()`: Returns the number of players currently connecting.
- `player.GetHumans()`: Returns a table of all connected human players.
- `player.Iterator()`: Returns an iterator function to loop through all connected players.
```

--------------------------------

### Render Functions - Other

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

Miscellaneous rendering functions, including setting scissor rectangles, managing shadows, and tone mapping.

```lua
Clear
ClearDepth
CopyTexture
CullMode
DepthRange
GetDXLevel
GetHDREnabled
GetToneMappingScaleLinear
RedownloadAllLightmaps
RenderFlashlights
RenderHUD
ResetToneMappingScale
SetGoalToneMappingScale
SetLightmapTexture
SetScissorRect
SetShadowColor
SetShadowDirection
SetShadowDistance
SetShadowsDisabled
```

--------------------------------

### Render Functions - Other

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519166

Miscellaneous rendering functions, including setting scissor rectangles, managing shadows, and tone mapping.

```lua
Clear
ClearDepth
CopyTexture
CullMode
DepthRange
GetDXLevel
GetHDREnabled
GetToneMappingScaleLinear
RedownloadAllLightmaps
RenderFlashlights
RenderHUD
ResetToneMappingScale
SetGoalToneMappingScale
SetLightmapTexture
SetScissorRect
SetShadowColor
SetShadowDirection
SetShadowDistance
SetShadowsDisabled
```

--------------------------------

### Render View Setup Functions (Facepunch)

Source: https://wiki.facepunch.com/gmod/WEAPON%3ATakeSecondaryAmmo~diff%3A565038

Function to get the current view setup.

```lua
GetViewSetup()
```

--------------------------------

### Garry's Mod UI Elements

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519490

Functions for creating and managing UI elements like labels and context menus in Garry's Mod.

```Lua
Label( text, parent )
CreateContextMenu( panel )
```

--------------------------------

### Get CEffectData Start Position

Source: https://wiki.facepunch.com/gmod/Structures/ModelMeshData~edit

Retrieves the starting position of a projectile or effect from CEffectData. Useful for effects that travel.

```lua
CEffectData:GetStart()
--[[--
Gets the start position of the CEffectData.

Returns:
    Vector: The start position.
--]]
```

--------------------------------

### DTab Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

Functions for managing DTab elements, including getting and setting panels and properties, and tab activation.

```Lua
GetPanel
GetPropertySheet
GetTabHeight
IsActive
SetPanel
SetPropertySheet
Setup
```

--------------------------------

### NPC Movement Delay

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519166

Sets and retrieves the delay before an NPC starts a movement action.

```Lua
SetMoveDelay( npc, delay )
```

--------------------------------

### GWEN UI Event Handling and Focus Management

Source: https://wiki.facepunch.com/gmod/Entity%3ASetupBones~edit

Functions related to handling user input events, managing focus between UI elements, and controlling mouse interactions.

```Lua
DragMousePress()
DragMouseRelease()
Droppable()
StartBoxSelection()
EndBoxSelection()
MouseCapture()
RequestFocus()
KillFocus()
HasFocus()
IsHovered()
IsChildHovered()
IsDragging()
IsMouseInputEnabled()
SetMouseInputEnabled()
IsKeyboardInputEnabled()
SetKeyBoardInputEnabled()
FocusNext()
FocusPrevious()
SelectAllOnFocus()
SelectAllText()
SelectNone()
ToggleSelection()
UnselectAll()
Receiver()
IsValid()
IsVisible()
Show()
Hide()
ToggleVisible()
SetVisible()
SetEnabled()
IsEnabled()
SetDropTarget()
IsDraggable()
SetDragParent()
```

--------------------------------

### Get CEffectData Start Position

Source: https://wiki.facepunch.com/gmod/~user%3A736396

Retrieves the start position Vector of a CEffectData object. Useful for effects with a defined start point.

```lua
CEffectData:GetStart( )
```

--------------------------------

### GMod Categories: Rendering and Visuals

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517161

Categorized lists related to rendering, including 2D and 3D functions and hooks, materials, and shaders.

```lua
2D Rendering Functions
2D Rendering Hooks
3D Rendering Functions
3D Rendering Hooks
Material Flags
Post-Processing Materials
Render Hook Order
Shaders
```

--------------------------------

### Get Player Information - Lua

Source: https://wiki.facepunch.com/gmod/Player%3AGetPlayerInfo~edit

Retrieves and prints information about a player or bot using the Player:GetPlayerInfo function. This function is available in the Shared realm and returns a table containing player details such as name, GUID, and more. The example demonstrates calling this function on entities and printing the resulting table.

```lua
PrintTable( Entity( 1 ):GetPlayerInfo() ) -- A player
PrintTable( Entity( 2 ):GetPlayerInfo() ) -- A bot
```

--------------------------------

### Garry's Mod Developer Guides - C++ and Binary Modules

Source: https://wiki.facepunch.com/gmod/Schedule%3AInit~edit

This section focuses on advanced development using C++ and binary modules for Garry's Mod. It covers setting up Visual Studio, creating binary modules with CMake and Premake, and techniques like detouring functions.

```markdown
## Developer Guides - C++ and Binary Modules

* C Lua: Functions
* Creating Binary Modules: CMake
* Creating Binary Modules: Premake
* Creating Binary Modules: Rust
* Detouring Functions with Binary Modules
* Setting Visual Studio Up for Making Binary Modules

```

--------------------------------

### DTab Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519490

Functions for managing DTab elements, including getting and setting panels and properties, and tab activation.

```Lua
GetPanel
GetPropertySheet
GetTabHeight
IsActive
SetPanel
SetPropertySheet
Setup
```

--------------------------------

### GWEN UI Hierarchy and Parent/Child Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

Functions for managing the hierarchical structure of GWEN UI elements, including getting and setting parent/child relationships and iterating through children.

```Lua
GetParent()
HasParent()
GetChild()
GetChildren()
GetChildrenInRect()
GetChildPosition()
GetClosestChild()
IsOurChild()
GetNumLines()
GetClassName()
GetDock()
GWEN_SetDock()
GWEN_SetMargin()
GWEN_SetPosition()
GWEN_SetSize()
SetParent()
MoveAbove()
MoveBelow()
MoveLeftOf()
MoveRightOf()
MoveToBack()
MoveToBefore()
MoveToFront()
InvalidateChildren()
InvalidateParent()
HasChildren()
NumSelectedChildren()
GetSelectedChildren()
GetSelectedTextRange()
GetSelectionCanvas()
SetSelectionCanvas()
IsSelectionCanvas()
```

--------------------------------

### Entity Input and Output

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

Functions for handling entity inputs and outputs, allowing for event-driven interactions.

```lua
Input()
Output()
```

--------------------------------

### GMod Timer: Start

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517283

Starts a timer that might have been paused or created in a non-active state. This function ensures the timer begins its countdown. It takes the timer name.

```lua
function timer.Start( timerName )
end
```

--------------------------------

### GWEN UI Hierarchy and Parent/Child Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517162

Functions for managing the hierarchical structure of GWEN UI elements, including getting and setting parent/child relationships and iterating through children.

```Lua
GetParent()
HasParent()
GetChild()
GetChildren()
GetChildrenInRect()
GetChildPosition()
GetClosestChild()
IsOurChild()
GetNumLines()
GetClassName()
GetDock()
GWEN_SetDock()
GWEN_SetMargin()
GWEN_SetPosition()
GWEN_SetSize()
SetParent()
MoveAbove()
MoveBelow()
MoveLeftOf()
MoveRightOf()
MoveToBack()
MoveToBefore()
MoveToFront()
InvalidateChildren()
InvalidateParent()
HasChildren()
NumSelectedChildren()
GetSelectedChildren()
GetSelectedTextRange()
GetSelectionCanvas()
SetSelectionCanvas()
IsSelectionCanvas()
```

--------------------------------

### GMod Categories: Miscellaneous

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517161

Other categorized lists, including blocked commands and default palettes.

```lua
Blocked ConCommands
Default Lists
Default Palette
```

--------------------------------

### GMod Documentation Categories

Source: https://wiki.facepunch.com/gmod/Entity%3ASetupBones~edit

A categorized list of documentation topics for GMod, covering various aspects of the game's development and functionality.

```lua
2D Rendering Functions
2D Rendering Hooks
3D Rendering Functions
3D Rendering Hooks
Base HUD Element List
Blocked ConCommands
Common Sounds
Common Weapon Models
CS:S Kill Icons
Cursors
Default Ammo Types
Default Effects
Default Fonts
Default Lists
Default Palette
DSP Presets
Entity Callbacks
File Search Paths
Flag Icon List
Global States
Gradients
Half-Life 2 Sounds List
Hint Class List
Lua Hooks Order
Material Flags
Post-Processing Materials
Render Hook Order
Shaders
Silkicons
VGUI and Derma Elements List
```

--------------------------------

### GMod Lua: Get Scripted Entity

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Retrieves a scripted entity by its name or class. Used to access and manipulate custom entities.

```lua
scripted_ents.Get( name )
```

--------------------------------

### DTab Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517161

Functions for managing DTab elements, including getting and setting panels and properties, and tab activation.

```Lua
GetPanel
GetPropertySheet
GetTabHeight
IsActive
SetPanel
SetPropertySheet
Setup
```

--------------------------------

### Entity Input and Output

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A513972

Functions for handling entity inputs and outputs, allowing for event-driven interactions.

```lua
Input()
Output()
```

--------------------------------

### Add File to Resource

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A561175

Adds a file to the game's resource system. This makes the file available for the game to load and use, such as models, textures, or sounds.

```lua
resource.AddFile( filePath )
```

--------------------------------

### Achievement System

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Functions for managing and tracking player achievements, including getting counts, descriptions, goals, and checking if an achievement has been achieved.

```Lua
-- Example: Incrementing a 'Baddies' counter for an achievement
if IsValid(player) then
    player:IncBaddies(1)
end

-- Example: Checking if an achievement is achieved
if player:IsAchieved("BalloonPopped") then
    print("Achievement unlocked!")
end
```

--------------------------------

### DTab Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A561175

Functions for managing DTab elements, including getting and setting panels and properties, and tab activation.

```Lua
GetPanel
GetPropertySheet
GetTabHeight
IsActive
SetPanel
SetPropertySheet
Setup
```

--------------------------------

### GWEN UI Hierarchy and Parent/Child Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A554509

Functions for managing the hierarchical structure of GWEN UI elements, including getting and setting parent/child relationships and iterating through children.

```Lua
GetParent()
HasParent()
GetChild()
GetChildren()
GetChildrenInRect()
GetChildPosition()
GetClosestChild()
IsOurChild()
GetNumLines()
GetClassName()
GetDock()
GWEN_SetDock()
GWEN_SetMargin()
GWEN_SetPosition()
GWEN_SetSize()
SetParent()
MoveAbove()
MoveBelow()
MoveLeftOf()
MoveRightOf()
MoveToBack()
MoveToBefore()
MoveToFront()
InvalidateChildren()
InvalidateParent()
HasChildren()
NumSelectedChildren()
GetSelectedChildren()
GetSelectedTextRange()
GetSelectionCanvas()
SetSelectionCanvas()
IsSelectionCanvas()
```

--------------------------------

### GWEN UI Hierarchy and Parent/Child Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A513972

Functions for managing the hierarchical structure of GWEN UI elements, including getting and setting parent/child relationships and iterating through children.

```Lua
GetParent()
HasParent()
GetChild()
GetChildren()
GetChildrenInRect()
GetChildPosition()
GetClosestChild()
IsOurChild()
GetNumLines()
GetClassName()
GetDock()
GWEN_SetDock()
GWEN_SetMargin()
GWEN_SetPosition()
GWEN_SetSize()
SetParent()
MoveAbove()
MoveBelow()
MoveLeftOf()
MoveRightOf()
MoveToBack()
MoveToBefore()
MoveToFront()
InvalidateChildren()
InvalidateParent()
HasChildren()
NumSelectedChildren()
GetSelectedChildren()
GetSelectedTextRange()
GetSelectionCanvas()
SetSelectionCanvas()
IsSelectionCanvas()
```

--------------------------------

### GWEN UI Hierarchy and Parent/Child Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A552474

Functions for managing the hierarchical structure of GWEN UI elements, including getting and setting parent/child relationships and iterating through children.

```Lua
GetParent()
HasParent()
GetChild()
GetChildren()
GetChildrenInRect()
GetChildPosition()
GetClosestChild()
IsOurChild()
GetNumLines()
GetClassName()
GetDock()
GWEN_SetDock()
GWEN_SetMargin()
GWEN_SetPosition()
GWEN_SetSize()
SetParent()
MoveAbove()
MoveBelow()
MoveLeftOf()
MoveRightOf()
MoveToBack()
MoveToBefore()
MoveToFront()
InvalidateChildren()
InvalidateParent()
HasChildren()
NumSelectedChildren()
GetSelectedChildren()
GetSelectedTextRange()
GetSelectionCanvas()
SetSelectionCanvas()
IsSelectionCanvas()
```

--------------------------------

### Workshop File Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A528523

Utilities for interacting with Garry's Mod Workshop files, including fetching subscribed items, publishing content, and retrieving user information.

```Lua
-- Example: Fetching subscribed workshop items
WorkshopFileBase.FetchSubscribed()

-- Example: Publishing a workshop file (requires more context and parameters)
-- WorkshopFileBase.Publish(filePath, title, description, tags)
```

--------------------------------

### GMod Entity: GetBrushPlaneCount

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A561175

Gets the number of brush planes associated with the entity. Returns an integer.

```Lua
Entity:GetBrushPlaneCount()
```

--------------------------------

### PhysEnv API

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A526509

Functions for configuring and querying the physics environment, including gravity and air density.

```APIDOC
## PhysEnv API

### Description
Functions to manage and query the physics simulation settings.

### Endpoints
- `physenv.AddSurfaceData(name, data)`: Adds custom surface data.
- `physenv.GetAirDensity()`: Gets the current air density.
- `physenv.GetGravity()`: Gets the current gravity vector.
- `physenv.GetLastSimulationTime()`: Gets the time of the last physics simulation step.
- `physenv.GetPerformanceSettings()`: Gets the current physics performance settings.
- `physenv.GetPhysicsPaused()`: Checks if the physics simulation is paused.
- `physenv.SetAirDensity(density)`: Sets the air density.
- `physenv.SetGravity(gravity)`: Sets the gravity vector.
- `physenv.SetPerformanceSettings(settings)`: Sets the physics performance settings.
- `physenv.SetPhysicsPaused(paused)`: Pauses or unpauses the physics simulation.

```

--------------------------------

### GWEN UI Hierarchy and Parent/Child Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Functions for managing the hierarchical structure of GWEN UI elements, including getting and setting parent/child relationships and iterating through children.

```Lua
GetParent()
HasParent()
GetChild()
GetChildren()
GetChildrenInRect()
GetChildPosition()
GetClosestChild()
IsOurChild()
GetNumLines()
GetClassName()
GetDock()
GWEN_SetDock()
GWEN_SetMargin()
GWEN_SetPosition()
GWEN_SetSize()
SetParent()
MoveAbove()
MoveBelow()
MoveLeftOf()
MoveRightOf()
MoveToBack()
MoveToBefore()
MoveToFront()
InvalidateChildren()
InvalidateParent()
HasChildren()
NumSelectedChildren()
GetSelectedChildren()
GetSelectedTextRange()
GetSelectionCanvas()
SetSelectionCanvas()
IsSelectionCanvas()
```

--------------------------------

### GMod Entity: GetBrushPlane

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A561175

Gets a specific brush plane of the entity. Used for brush-based entities.

```Lua
Entity:GetBrushPlane(planeIndex)
```

--------------------------------

### Setting Up Visual Studio for Binary Modules

Source: https://wiki.facepunch.com/gmod/WEAPON%3APrimaryAttack~history

Provides instructions on configuring Visual Studio for the development of binary modules for Garry's Mod. This includes setting up include paths, libraries, and build configurations.

```powershell
# Example PowerShell script to configure a Visual Studio project

$sln = "MyGmodModule.sln"
$vcxproj = "MyGmodModule.vcxproj"

# Add include directories for GMod API
# You might need to parse the .vcxproj file or use MSBuild APIs for proper integration
# Example: Add "$(SolutionDir)garrysmod\include" to VC++ Directories -> Include Directories

# Add library directories and link libraries
# Example: Add "$(SolutionDir)garrysmod\bin" to VC++ Directories -> Library Directories
# Example: Add "GModApi.lib" to Linker -> Input -> Additional Dependencies

Write-Host "Visual Studio project configuration steps might involve manual edits or custom build scripts."
```

--------------------------------

### GMod Entity: GetBloodColor

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A561175

Gets the blood color of the entity, if applicable. Returns a color value.

```Lua
Entity:GetBloodColor()
```

--------------------------------

### DListView Methods

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517283

Comprehensive methods for DListViews, covering column management, line manipulation, sorting, and selection.

```Lua
DListView:DoDoubleClick()
DListView:OnRowRightClick()
DListView:OnRowSelected()
DListView:AddColumn()
DListView:AddLine()
DListView:ClearSelection()
DListView:ColumnWidth()
DListView:DataLayout()
DListView:DisableScrollbar()
DListView:FixColumnsLayout()
DListView:GetCanvas()
DListView:GetDataHeight()
DListView:GetDirty()
DListView:GetHeaderHeight()
DListView:GetHideHeaders()
DListView:GetInnerTall()
DListView:GetLine()
DListView:GetLines()
DListView:GetMultiSelect()
DListView:GetSelected()
DListView:GetSelectedLine()
DListView:GetSortable()
DListView:GetSortedID()
DListView:OnClickLine()
DListView:OnRequestResize()
DListView:RemoveLine()
DListView:SelectFirstItem()
DListView:SelectItem()
DListView:SetDataHeight()
DListView:SetDirty()
DListView:SetHeaderHeight()
DListView:SetHideHeaders()
DListView:SetMultiSelect()
DListView:SetSortable()
DListView:SortByColumn()
DListView:SortByColumns()
```

--------------------------------

### GMod Entity: GetAnimTimeInterval

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A561175

Gets the time interval for the current animation sequence. Returns a float.

```Lua
Entity:GetAnimTimeInterval()
```

--------------------------------

### Setting Up Visual Studio for Binary Modules

Source: https://wiki.facepunch.com/gmod/NEXTBOT%3AOnStuck~history

Provides instructions on configuring Visual Studio IDE for developing C++ binary modules for Garry's Mod. This includes setting up include paths, libraries, and build configurations.

```cpp
// Visual Studio Project Configuration Steps:

// 1. Create a New Project:
//    - File -> New -> Project...
//    - Under "Visual C++", select "Dynamic-Link Library (DLL)"
//    - Name your project (e.g., MyGmodModule) and choose a location.

// 2. Configure Project Properties:
//    - Right-click on your project in the Solution Explorer and select "Properties".

// 3. General Settings:
//    - Configuration: "All Configurations", Platform: "All Platforms"
//    - Configuration Type: "Dynamic Library (.dll)"

// 4. VC++ Directories:
//    - Configuration: "All Configurations", Platform: "Win32" (or "x64" if targeting 64-bit)
//    - Include Directories:
//        - Add the path to your Garry's Mod SDK's "include" folder.
//        - Example: C:\Program Files (x86)\Steam\steamapps\common\GarrysMod\garrysmod\sdk\include
//    - Library Directories:
//        - Add the path to your Garry's Mod SDK's "lib" folder.
//        - Example: C:\Program Files (x86)\Steam\steamapps\common\GarrysMod\garrysmod\sdk\lib

// 5. C/C++ -> General:
//    - Precompiled Header: "Not Using Precompiled Headers" (or configure as needed).

// 6. C/C++ -> Preprocessor:
//    - Preprocessor Definitions:
//        - Add `GMOD_BUILD` and potentially platform-specific defines like `GMOD_WINDOWS_X86` or `GMOD_LINUX_X64` if your code requires them.

// 7. Linker -> Input:
//    - Additional Dependencies:
//        - Add any necessary Garry's Mod library files (e.g., `tier0.lib`, `vstdlib.lib` if using VPhysics or other Source SDK components).

// 8. Linker -> System:
//    - SubSystem: "Console" (usually for DLLs that interact with the game console).

// 9. Build Events -> Post-Build Event:
//    - Command Line:
//        - Command to copy the generated DLL to the correct Garry's Mod addon folder.
//        - Example (for 32-bit): copy "$(TargetPath)" "C:\\Program Files (x86)\\Steam\\steamapps\\common\\GarrysMod\\garrysmod\\addons\\my_gmod_module\\lua\\bin\\$(TargetName)$(TargetExt)"

// 10. Compile and Build:
//     - Build -> Build Solution

```

--------------------------------

### GMod Entity: GetAngles

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A561175

Gets the current world-space angles of the entity. Returns a QAngles object.

```Lua
Entity:GetAngles()
```

--------------------------------

### Manual Positioning Example

Source: https://wiki.facepunch.com/gmod/Introduction_To_Using_Derma~edit

Demonstrates manual positioning of UI elements using SetPos. This method offers precise control but is less flexible for dynamic designs.

```lua
myTitleLabel:SetPos( 10, 10 )
myCloseButton:SetPos( panelW - 110, panelH - 40 )
myCloseButton:SetSize( 100, 30 )
```

--------------------------------

### Initialization and Utility Functions

Source: https://wiki.facepunch.com/gmod/Entity%3AStopMotionController~history

Functions for starting processes and writing various data types.

```APIDOC
## Initialization and Utility Functions

### Description
This group includes functions for initiating processes and writing a variety of data types, such as angles, booleans, colors, and custom data structures.

### Methods
- Start
- WriteAngle
- WriteBit
- WriteBool
- WriteColor
- WriteData
- WriteDouble
- WriteEntity
- WriteFloat
- WriteInt
- WriteMatrix
- WriteNormal
- WritePlayer
- WriteString
- WriteTable
- WriteType
- WriteUInt
- WriteUInt64
- WriteVector
```

--------------------------------

### GMod Entity: GetAbsVelocity

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A561175

Gets the absolute velocity of the entity in world space. Returns a vector.

```Lua
Entity:GetAbsVelocity()
```

--------------------------------

### DTab Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517162

Functions for managing DTab elements, including getting and setting panels and properties, and tab activation.

```Lua
GetPanel
GetPropertySheet
GetTabHeight
IsActive
SetPanel
SetPropertySheet
Setup
```

--------------------------------

### Garry's Mod API: Engine Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519490

Interacts with the Garry's Mod engine, managing game modes, addons, demos, and video settings. It also provides access to frame timing and server information.

```lua
engine.AbsoluteFrameTime()
engine.ServerFrameTime()
engine.TickCount()
engine.TickInterval()
engine.GetAddons()
engine.GetGamemodes()
engine.GetGames()
engine.GetUserContent()
engine.IsPlayingDemo()
engine.IsRecordingDemo()
engine.GetDemoPlaybackStartTick()
engine.GetDemoPlaybackTick()
engine.GetDemoPlaybackTimeScale()
engine.GetDemoPlaybackTotalTicks()
engine.OpenDupe(filename)
engine.WriteDupe(filename, data)
engine.WriteSave(filename, data)
engine.SetMounted(addonName, mounted)
engine.ActiveGamemode()
engine.CloseServer()
engine.LightStyle(index, style)
engine.VideoSettings(settings)
```

--------------------------------

### GMod Entity: GetBrushPlaneCount

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A554509

Gets the number of brush planes associated with the entity. Returns an integer.

```Lua
Entity:GetBrushPlaneCount()
```

--------------------------------

### GMod Lua: Query Server List

Source: https://wiki.facepunch.com/gmod/Entity%3ASetupBones~edit

Initiates a query to find available game servers based on specified criteria.

```lua
serverlist.Query( filter, callback )
```

--------------------------------

### GMod Entity: GetBrushPlane

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A554509

Gets a specific brush plane of the entity. Used for brush-based entities.

```Lua
Entity:GetBrushPlane(planeIndex)
```

--------------------------------

### GMod Lua: Get Search Results

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519490

Retrieves search results from registered providers based on a query string.

```lua
search.GetResults( query )
```

--------------------------------

### GMod Entity: GetBloodColor

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A554509

Gets the blood color of the entity, if applicable. Returns a color value.

```Lua
Entity:GetBloodColor()
```

--------------------------------

### GMod Entity: GetAnimTimeInterval

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A554509

Gets the time interval for the current animation sequence. Returns a float.

```Lua
Entity:GetAnimTimeInterval()
```

--------------------------------

### GMod Entity: GetAngles

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A554509

Gets the current world-space angles of the entity. Returns a QAngles object.

```Lua
Entity:GetAngles()
```

--------------------------------

### C++ Binary Modules for Garry's Mod

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

This section explains how to create C++ binary modules for Garry's Mod, covering build systems like CMake and Premake, Rust integration, and function detouring.

```cpp
// C Lua: Functions
// How C++ functions can be exposed to Lua.

// Creating Binary Modules: CMake
// Using CMake build system for compiling C++ modules.

// Creating Binary Modules: Premake
// Using Premake build system for compiling C++ modules.

// Creating Binary Modules: Rust
// Integrating Rust code into Garry's Mod modules.

// Detouring Functions with Binary Modules
// Techniques for intercepting and modifying existing game functions using C++ modules.

// Setting Visual Studio Up for Making Binary Modules
// Configuration steps for Visual Studio to compile GMod binary modules.
```

--------------------------------

### Garry's Mod API: Engine Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A554509

Interacts with the Garry's Mod engine, managing game modes, addons, demos, and video settings. It also provides access to frame timing and server information.

```lua
engine.AbsoluteFrameTime()
engine.ServerFrameTime()
engine.TickCount()
engine.TickInterval()
engine.GetAddons()
engine.GetGamemodes()
engine.GetGames()
engine.GetUserContent()
engine.IsPlayingDemo()
engine.IsRecordingDemo()
engine.GetDemoPlaybackStartTick()
engine.GetDemoPlaybackTick()
engine.GetDemoPlaybackTimeScale()
engine.GetDemoPlaybackTotalTicks()
engine.OpenDupe(filename)
engine.WriteDupe(filename, data)
engine.WriteSave(filename, data)
engine.SetMounted(addonName, mounted)
engine.ActiveGamemode()
engine.CloseServer()
engine.LightStyle(index, style)
engine.VideoSettings(settings)
```

--------------------------------

### GMod Entity: GetAbsVelocity

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A554509

Gets the absolute velocity of the entity in world space. Returns a vector.

```Lua
Entity:GetAbsVelocity()
```

--------------------------------

### KillIcon API

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Provides functions for managing and rendering kill icons.

```APIDOC
## Add

### Description
Adds a kill icon.

### Method
N/A

### Endpoint
N/A

## AddAlias

### Description
Adds an alias for a kill icon.

### Method
N/A

### Endpoint
N/A

## AddFont

### Description
Adds a font for kill icons.

### Method
N/A

### Endpoint
N/A

## AddTexCoord

### Description
Adds texture coordinates for a kill icon.

### Method
N/A

### Endpoint
N/A

## Draw

### Description
Draws a kill icon.

### Method
N/A

### Endpoint
N/A

## Exists

### Description
Checks if a kill icon exists.

### Method
N/A

### Endpoint
N/A

## GetSize

### Description
Gets the size of a kill icon.

### Method
N/A

### Endpoint
N/A

## Render

### Description
Renders a kill icon.

### Method
N/A

### Endpoint
N/A
```

--------------------------------

### GMod Entity: GetBrushPlaneCount

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A552474

Gets the number of brush planes associated with the entity. Returns an integer.

```Lua
Entity:GetBrushPlaneCount()
```

--------------------------------

### Garry's Mod UI Elements

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A552474

Functions for creating and managing UI elements like labels and context menus in Garry's Mod.

```Lua
Label( text, parent )
CreateContextMenu( panel )
```

--------------------------------

### GMod Entity: GetBrushPlane

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A552474

Gets a specific brush plane of the entity. Used for brush-based entities.

```Lua
Entity:GetBrushPlane(planeIndex)
```

--------------------------------

### GMod Entity: GetBloodColor

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A552474

Gets the blood color of the entity, if applicable. Returns a color value.

```Lua
Entity:GetBloodColor()
```

--------------------------------

### GMod Entity: GetAnimTimeInterval

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A552474

Gets the time interval for the current animation sequence. Returns a float.

```Lua
Entity:GetAnimTimeInterval()
```

--------------------------------

### Garry's Mod UI Elements

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A554509

Functions for creating and managing UI elements like labels and context menus in Garry's Mod.

```Lua
Label( text, parent )
CreateContextMenu( panel )
```

--------------------------------

### GMod Entity: GetAngles

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A552474

Gets the current world-space angles of the entity. Returns a QAngles object.

```Lua
Entity:GetAngles()
```

--------------------------------

### Garry's Mod - Developer Reference: General Utility Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

Reference for various general utility functions like collectgarbage and ClearProblem.

```lua
-- collectgarbage
-- Manually triggers garbage collection.

-- ClearProblem
-- Clears a specific problem entry.
```

--------------------------------

### GMod Entity: GetAbsVelocity

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A552474

Gets the absolute velocity of the entity in world space. Returns a vector.

```Lua
Entity:GetAbsVelocity()
```

--------------------------------

### Menu and Menubar Functions in Garry's Mod

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519490

Functions for recording menu frames and initializing menubar elements.

```Lua
RecordFrame()
Init()
IsParent()
ParentTo()
```

--------------------------------

### GMod Entity: GetBrushPlaneCount

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A528523

Gets the number of brush planes associated with the entity. Returns an integer.

```Lua
Entity:GetBrushPlaneCount()
```

--------------------------------

### Menu and Menubar Functions in Garry's Mod

Source: https://wiki.facepunch.com/gmod/Entity%3ASetupBones~edit

Functions for recording menu frames and initializing menubar elements.

```Lua
RecordFrame()
Init()
IsParent()
ParentTo()
```

--------------------------------

### GMod Entity: GetBrushPlane

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A528523

Gets a specific brush plane of the entity. Used for brush-based entities.

```Lua
Entity:GetBrushPlane(planeIndex)
```

--------------------------------

### Render Functions - Effects and Post-Processing

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Functions for applying visual effects, post-processing, and managing render states.

```APIDOC
## Render Functions - Effects and Post-Processing

### Description
Controls various rendering effects and states, such as bloom, fog, color modulation, tone mapping, and screen effects. It also handles render target operations like blurring and copying, as well as enabling/disabling features like clipping and alpha writing.

### Methods
- BlurRenderTarget
- Capture
- CapturePixels
- Clear
- ClearBuffersObeyStencil
- ClearDepth
- ClearRenderTarget
- ClearStencil
- ClearStencilBufferRectangle
- CopyRenderTargetToTexture
- CopyTexture
- CullMode
- DepthRange
- EnableClipping
- FogColor
- FogEnd
- FogMaxDensity
- FogMode
- FogStart
- GetAmbientLightColor
- GetBloomTex0
- GetBloomTex1
- GetColorModulation
- GetDXLevel
- GetFogColor
- GetFogDistances
- GetFogMode
- GetFullScreenDepthTexture
- GetHDREnabled
- GetLightColor
- GetMoBlurTex0
- GetMoBlurTex1
- GetMorphTex0
- GetMorphTex1
- GetPowerOfTwoTexture
- GetRefractTexture
- GetRenderTarget
- GetResolvedFullFrameDepth
- GetScreenEffectTexture
- GetSmallTex0
- GetSmallTex1
- GetSuperFPTex
- GetSuperFPTex2
- GetSurfaceColor
- GetToneMappingScaleLinear
- MaterialOverride
- MaterialOverrideByIndex
- MaxTextureHeight
- MaxTextureWidth
- Model
- ModelMaterialOverride
- OverrideAlphaWriteEnable
- OverrideBlend
- OverrideBlendFunc
- OverrideColorWriteEnable
- OverrideDepthEnable
- PerformFullScreenStencilOperation
- PopCustomClipPlane
- PopFilterMag
- PopFilterMin
- PopFlashlightMode
- PushCustomClipPlane
- PushFilterMag
- PushFilterMin
- PushFlashlightMode
- ReadPixel
- RedownloadAllLightmaps
- RenderFlashlights
- RenderHUD
- ResetModelLighting
- ResetToneMappingScale
- SetAmbientLight
- SetBlend
- SetColorMaterial
- SetColorMaterialIgnoreZ
- SetColorModulation
- SetFogZ
- SetGoalToneMappingScale
- SetLightingMode
- SetLightingOrigin
- SetLightmapTexture
- SetLocalModelLights
- SetMaterial
- SetModelLighting
- SetShadowColor
- SetShadowDirection
- SetShadowDistance
- SetShadowsDisabled
- SetStencilCompareFunction
- SetStencilEnable
- SetStencilFailOperation
- SetStencilPassOperation
- SetStencilReferenceValue
```

--------------------------------

### GMod Entity: GetBloodColor

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A528523

Gets the blood color of the entity, if applicable. Returns a color value.

```Lua
Entity:GetBloodColor()
```

--------------------------------

### Project: /websites/wiki_facepunch_gmod

Source: https://wiki.facepunch.com/gmod/PLAYER%3ASetupDataTables~edit

This section provides documentation for functions related to project management and saving maps.

```APIDOC
## SaveMap

### Description
Saves the current map.

### Method
Not specified

### Endpoint
Not specified

### Parameters
#### Path Parameters
None

#### Query Parameters
None

#### Request Body
None

### Request Example
None

### Response
#### Success Response (200)
None

#### Response Example
None

## ShouldSaveEntity

### Description
Determines if an entity should be saved.

### Method
Not specified

### Endpoint
Not specified

### Parameters
#### Path Parameters
None

#### Query Parameters
None

#### Request Body
None

### Request Example
None

### Response
#### Success Response (200)
None

#### Response Example
None
```

--------------------------------

### GMod Entity: GetAnimTimeInterval

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A528523

Gets the time interval for the current animation sequence. Returns a float.

```Lua
Entity:GetAnimTimeInterval()
```

--------------------------------

### GMod Entity: GetAngles

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A528523

Gets the current world-space angles of the entity. Returns a QAngles object.

```Lua
Entity:GetAngles()
```

--------------------------------

### Derma UI: Context and Control Panel

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

This snippet covers functions related to context management and control panel functionalities in Derma UI. It includes methods for setting console variables, adding controls, and managing UI elements like color pickers.

```lua
ContextBase.ControlValues 
ContextBase.ConVar 
ContextBase.SetConVar 
ContextBase.TestForChanges 
ControlPanel.AddControl 
ControlPanel.AddPanel 
ControlPanel.ClearControls 
ControlPanel.ColorPicker 
ControlPanel.ControlValues 
ControlPanel.FillViaFunction 
ControlPanel.GetEmbeddedPanel 
ControlPanel.KeyBinder 
ControlPanel.MatSelect 
ControlPanel.ToolPresets
```

--------------------------------

### Package Functions

Source: https://wiki.facepunch.com/gmod/Entity%3ASetupBones~edit

Provides information about loaded packages and allows viewing all available packages.

```APIDOC
## Package Functions

### Description
Functions related to managing and inspecting Lua packages.

### Endpoints

*   **GET /package/loaded**
    *   Description: Returns a list of all loaded packages.
*   **GET /package/seeall**
    *   Description: Returns a list of all available packages.
```

--------------------------------

### GMod Entity: GetAbsVelocity

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A528523

Gets the absolute velocity of the entity in world space. Returns a vector.

```Lua
Entity:GetAbsVelocity()
```

--------------------------------

### GMod Entity: GetBrushPlaneCount

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519490

Gets the number of brush planes associated with the entity. Returns an integer.

```Lua
Entity:GetBrushPlaneCount()
```

--------------------------------

### Print 'Hello World!' in Garry's Mod Console

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A561175

This snippet demonstrates how to use the global 'print' function to display a message in the Garry's Mod developer console. It serves as the fundamental first step in scripting.

```lua
print( "Hello World!" )
```

--------------------------------

### GMod Entity: GetBrushPlane

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519490

Gets a specific brush plane of the entity. Used for brush-based entities.

```Lua
Entity:GetBrushPlane(planeIndex)
```

--------------------------------

### VGUI Panel Management in Garry's Mod

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519166

Functions for creating, registering, and managing VGUI panels and controls. Includes checks for existence, focus, and world interaction.

```lua
function Create( panelType, parent ) end
function CreateFromTable( tbl ) end
function CreateX( panelType, parent, x, y, w, h ) end
function CursorVisible(  ) end
function Exists(  ) end
function FocusedHasParent(  ) end
function GetAll(  ) end
function GetControlTable(  ) end
function GetHoveredPanel(  ) end
function GetKeyboardFocus(  ) end
function GetWorldPanel(  ) end
function IsHoveringWorld(  ) end
function Register( panelType, panelClass ) end
function RegisterFile( fileName ) end
function RegisterTable( tbl ) end
```

--------------------------------

### GMod Entity: GetBloodColor

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519490

Gets the blood color of the entity, if applicable. Returns a color value.

```Lua
Entity:GetBloodColor()
```

--------------------------------

### GMod Entity: GetAnimTimeInterval

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519490

Gets the time interval for the current animation sequence. Returns a float.

```Lua
Entity:GetAnimTimeInterval()
```

--------------------------------

### GMod Entity: GetAngles

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519490

Gets the current world-space angles of the entity. Returns a QAngles object.

```Lua
Entity:GetAngles()
```

--------------------------------

### DListView Methods

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A526509

Comprehensive methods for DListViews, covering column management, line manipulation, sorting, and selection.

```Lua
DListView:DoDoubleClick()
DListView:OnRowRightClick()
DListView:OnRowSelected()
DListView:AddColumn()
DListView:AddLine()
DListView:ClearSelection()
DListView:ColumnWidth()
DListView:DataLayout()
DListView:DisableScrollbar()
DListView:FixColumnsLayout()
DListView:GetCanvas()
DListView:GetDataHeight()
DListView:GetDirty()
DListView:GetHeaderHeight()
DListView:GetHideHeaders()
DListView:GetInnerTall()
DListView:GetLine()
DListView:GetLines()
DListView:GetMultiSelect()
DListView:GetSelected()
DListView:GetSelectedLine()
DListView:GetSortable()
DListView:GetSortedID()
DListView:OnClickLine()
DListView:OnRequestResize()
DListView:RemoveLine()
DListView:SelectFirstItem()
DListView:SelectItem()
DListView:SetDataHeight()
DListView:SetDirty()
DListView:SetHeaderHeight()
DListView:SetHideHeaders()
DListView:SetMultiSelect()
DListView:SetSortable()
DListView:SortByColumn()
DListView:SortByColumns()
```

--------------------------------

### GMod Entity: GetAbsVelocity

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519490

Gets the absolute velocity of the entity in world space. Returns a vector.

```Lua
Entity:GetAbsVelocity()
```

--------------------------------

### CNavArea Class Methods

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517283

Provides methods for interacting with navigation areas, including adding attributes, drawing, and managing connections.

```lua
-- Add attributes to the navigation area
CNavArea:AddAttributes( attributes )

-- Add a hiding spot to the navigation area
CNavArea:AddHidingSpot( spot )

-- Add the area to the closed list for pathfinding
CNavArea:AddToClosedList()

-- Add the area to the open list for pathfinding
CNavArea:AddToOpenList()

-- Clear the search lists (open and closed) for the area
CNavArea:ClearSearchLists()

-- Compute the height change between adjacent areas
CNavArea:ComputeAdjacentConnectionHeightChange( otherArea )

-- Compute the direction towards a target point
CNavArea:ComputeDirection( targetPos )

-- Compute the ground height change at a point
CNavArea:ComputeGroundHeightChange( pos )

-- Connect this area to another navigation area
CNavArea:ConnectTo( otherArea )

-- Check if a point is contained within the navigation area
CNavArea:Contains( pos )

-- Disconnect this area from another navigation area
CNavArea:Disconnect( otherArea )

-- Draw the navigation area
CNavArea:Draw()

-- Draw the hiding spots within the navigation area
CNavArea:DrawSpots()

```

--------------------------------

### CNavArea Class Methods

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519166

Provides methods for interacting with navigation areas, including adding attributes, drawing, and managing connections.

```lua
-- Add attributes to the navigation area
CNavArea:AddAttributes( attributes )

-- Add a hiding spot to the navigation area
CNavArea:AddHidingSpot( spot )

-- Add the area to the closed list for pathfinding
CNavArea:AddToClosedList()

-- Add the area to the open list for pathfinding
CNavArea:AddToOpenList()

-- Clear the search lists (open and closed) for the area
CNavArea:ClearSearchLists()

-- Compute the height change between adjacent areas
CNavArea:ComputeAdjacentConnectionHeightChange( otherArea )

-- Compute the direction towards a target point
CNavArea:ComputeDirection( targetPos )

-- Compute the ground height change at a point
CNavArea:ComputeGroundHeightChange( pos )

-- Connect this area to another navigation area
CNavArea:ConnectTo( otherArea )

-- Check if a point is contained within the navigation area
CNavArea:Contains( pos )

-- Disconnect this area from another navigation area
CNavArea:Disconnect( otherArea )

-- Draw the navigation area
CNavArea:Draw()

-- Draw the hiding spots within the navigation area
CNavArea:DrawSpots()

```

--------------------------------

### Alpha Bar Value and Color

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519490

Functions for getting and setting the value and color of an alpha bar.

```Lua
DAlphaBar.OnChange
DAlphaBar.GetBarColor
DAlphaBar.GetValue
DAlphaBar.SetBarColor
DAlphaBar.SetValue
```

--------------------------------

### CNavArea Class Methods

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A552474

Provides methods for interacting with navigation areas, including adding attributes, drawing, and managing connections.

```lua
-- Add attributes to the navigation area
CNavArea:AddAttributes( attributes )

-- Add a hiding spot to the navigation area
CNavArea:AddHidingSpot( spot )

-- Add the area to the closed list for pathfinding
CNavArea:AddToClosedList()

-- Add the area to the open list for pathfinding
CNavArea:AddToOpenList()

-- Clear the search lists (open and closed) for the area
CNavArea:ClearSearchLists()

-- Compute the height change between adjacent areas
CNavArea:ComputeAdjacentConnectionHeightChange( otherArea )

-- Compute the direction towards a target point
CNavArea:ComputeDirection( targetPos )

-- Compute the ground height change at a point
CNavArea:ComputeGroundHeightChange( pos )

-- Connect this area to another navigation area
CNavArea:ConnectTo( otherArea )

-- Check if a point is contained within the navigation area
CNavArea:Contains( pos )

-- Disconnect this area from another navigation area
CNavArea:Disconnect( otherArea )

-- Draw the navigation area
CNavArea:Draw()

-- Draw the hiding spots within the navigation area
CNavArea:DrawSpots()

```

--------------------------------

### Weapon ViewModel Positioning

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519490

Functions specifically for getting and setting the position of the weapon's viewmodel.

```Lua
GetViewModelPosition
```

--------------------------------

### Garry's Mod Lua: C++ Binary Module Creation (Rust)

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A513972

This snippet provides an example of creating a Garry's Mod binary module using Rust. It includes the necessary Rust code structure and mentions the build process considerations for integrating Rust modules with Garry's Mod.

```rust
// In your Cargo.toml:
// [lib]
// crate-type = ["cdylib"]

// In your main.rs file:
#[no_mangle]
pub extern "C" fn myserverfunction(ply: *mut lua::lua_State) -> i32 {
    println!("Rust module loaded!");
    0
}

// You would typically use a FFI library to interact with Lua states.
```

--------------------------------

### Garry's Mod UI Elements

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517161

Functions for creating and managing UI elements like labels and context menus in Garry's Mod.

```Lua
Label( text, parent )
CreateContextMenu( panel )
```

--------------------------------

### GMod Entity: GetBrushPlaneCount

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517162

Gets the number of brush planes associated with the entity. Returns an integer.

```Lua
Entity:GetBrushPlaneCount()
```

--------------------------------

### GMod Entity: GetBrushPlane

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517162

Gets a specific brush plane of the entity. Used for brush-based entities.

```Lua
Entity:GetBrushPlane(planeIndex)
```

--------------------------------

### NPC State and Task Tracking

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519166

Functions for managing the NPC's current state, task status, and tracking when damage was taken from an enemy.

```Lua
GetNPCState( npc )
SetTaskStatus( npc, status )
GetTaskStatus( npc )
MarkTookDamageFromEnemy( npc, time )
GetLastTimeTookDamageFromEnemy( npc )
```

--------------------------------

### Entity Input and Output

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A526509

Functions for handling entity inputs and outputs, allowing for event-driven interactions.

```lua
Input()
Output()
```

--------------------------------

### GMod Entity: GetBloodColor

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517162

Gets the blood color of the entity, if applicable. Returns a color value.

```Lua
Entity:GetBloodColor()
```

--------------------------------

### Menu and Menubar Functions in Garry's Mod

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A552474

Functions for recording menu frames and initializing menubar elements.

```Lua
RecordFrame()
Init()
IsParent()
ParentTo()
```

--------------------------------

### CNavArea Class Methods

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Provides methods for interacting with navigation areas, including adding attributes, drawing, and managing connections.

```lua
-- Add attributes to the navigation area
CNavArea:AddAttributes( attributes )

-- Add a hiding spot to the navigation area
CNavArea:AddHidingSpot( spot )

-- Add the area to the closed list for pathfinding
CNavArea:AddToClosedList()

-- Add the area to the open list for pathfinding
CNavArea:AddToOpenList()

-- Clear the search lists (open and closed) for the area
CNavArea:ClearSearchLists()

-- Compute the height change between adjacent areas
CNavArea:ComputeAdjacentConnectionHeightChange( otherArea )

-- Compute the direction towards a target point
CNavArea:ComputeDirection( targetPos )

-- Compute the ground height change at a point
CNavArea:ComputeGroundHeightChange( pos )

-- Connect this area to another navigation area
CNavArea:ConnectTo( otherArea )

-- Check if a point is contained within the navigation area
CNavArea:Contains( pos )

-- Disconnect this area from another navigation area
CNavArea:Disconnect( otherArea )

-- Draw the navigation area
CNavArea:Draw()

-- Draw the hiding spots within the navigation area
CNavArea:DrawSpots()

```

--------------------------------

### GMod Entity: GetAnimTimeInterval

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517162

Gets the time interval for the current animation sequence. Returns a float.

```Lua
Entity:GetAnimTimeInterval()
```

--------------------------------

### GMod Entity: GetAngles

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517162

Gets the current world-space angles of the entity. Returns a QAngles object.

```Lua
Entity:GetAngles()
```

--------------------------------

### GMod Entity: GetAbsVelocity

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517162

Gets the absolute velocity of the entity in world space. Returns a vector.

```Lua
Entity:GetAbsVelocity()
```

--------------------------------

### Add and Configure a Button

Source: https://wiki.facepunch.com/gmod/Introduction_To_Using_Derma~edit

Illustrates creating a DButton, setting its text, defining its size, and positioning it relative to its parent panel. It prepares the button for further interaction setup.

```lua
local myCloseButton = vgui.Create( "DButton", myBasePanel )
myCloseButton:SetText( "Close Me" )
myCloseButton:SetSize( 100, 30 )
local panelW, panelH = myBasePanel:GetSize()
myCloseButton:SetPos( panelW - 110, panelH - 40 )
```

--------------------------------

### HTTP Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A528523

Handles HTTP requests, including fetching data and sending POST requests.

```APIDOC
## HTTP Functions

### Description
Functions for making HTTP requests, such as fetching data from URLs or sending data using the POST method.

### Endpoints
- `Fetch`
- `Post`
```

--------------------------------

### GMod Entity: GetBrushPlaneCount

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517161

Gets the number of brush planes associated with the entity. Returns an integer.

```Lua
Entity:GetBrushPlaneCount()
```

--------------------------------

### GMod Documentation Categories

Source: https://wiki.facepunch.com/gmod/Entity%3ASetupBones~edit

A categorized list of documentation topics for GMod, covering various aspects of the game's development and functionality.

```lua
2D Rendering Functions
2D Rendering Hooks
3D Rendering Functions
3D Rendering Hooks
Base HUD Element List
Blocked ConCommands
Common Sounds
Common Weapon Models
CS:S Kill Icons
Cursors
Default Ammo Types
Default Effects
Default Fonts
Default Lists
Default Palette
DSP Presets
Entity Callbacks
File Search Paths
Flag Icon List
Global States
Gradients
Half-Life 2 Sounds List
Hint Class List
Lua Hooks Order
Material Flags
Post-Processing Materials
Render Hook Order
Shaders
Silkicons
VGUI and Derma Elements List
```

--------------------------------

### CNavArea Class Methods

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517161

Provides methods for interacting with navigation areas, including adding attributes, drawing, and managing connections.

```lua
-- Add attributes to the navigation area
CNavArea:AddAttributes( attributes )

-- Add a hiding spot to the navigation area
CNavArea:AddHidingSpot( spot )

-- Add the area to the closed list for pathfinding
CNavArea:AddToClosedList()

-- Add the area to the open list for pathfinding
CNavArea:AddToOpenList()

-- Clear the search lists (open and closed) for the area
CNavArea:ClearSearchLists()

-- Compute the height change between adjacent areas
CNavArea:ComputeAdjacentConnectionHeightChange( otherArea )

-- Compute the direction towards a target point
CNavArea:ComputeDirection( targetPos )

-- Compute the ground height change at a point
CNavArea:ComputeGroundHeightChange( pos )

-- Connect this area to another navigation area
CNavArea:ConnectTo( otherArea )

-- Check if a point is contained within the navigation area
CNavArea:Contains( pos )

-- Disconnect this area from another navigation area
CNavArea:Disconnect( otherArea )

-- Draw the navigation area
CNavArea:Draw()

-- Draw the hiding spots within the navigation area
CNavArea:DrawSpots()

```

--------------------------------

### GMod Entity: GetBrushPlane

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517161

Gets a specific brush plane of the entity. Used for brush-based entities.

```Lua
Entity:GetBrushPlane(planeIndex)
```

--------------------------------

### Menu and Menubar Functions in Garry's Mod

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

Functions for recording menu frames and initializing menubar elements.

```Lua
RecordFrame()
Init()
IsParent()
ParentTo()
```

--------------------------------

### GMod Entity: GetBloodColor

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517161

Gets the blood color of the entity, if applicable. Returns a color value.

```Lua
Entity:GetBloodColor()
```

--------------------------------

### GMod Entity: GetAnimTimeInterval

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517161

Gets the time interval for the current animation sequence. Returns a float.

```Lua
Entity:GetAnimTimeInterval()
```

--------------------------------

### GMod Entity: GetAngles

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517161

Gets the current world-space angles of the entity. Returns a QAngles object.

```Lua
Entity:GetAngles()
```

--------------------------------

### CNavArea Class Methods

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A561175

Provides methods for interacting with navigation areas, including adding attributes, drawing, and managing connections.

```lua
-- Add attributes to the navigation area
CNavArea:AddAttributes( attributes )

-- Add a hiding spot to the navigation area
CNavArea:AddHidingSpot( spot )

-- Add the area to the closed list for pathfinding
CNavArea:AddToClosedList()

-- Add the area to the open list for pathfinding
CNavArea:AddToOpenList()

-- Clear the search lists (open and closed) for the area
CNavArea:ClearSearchLists()

-- Compute the height change between adjacent areas
CNavArea:ComputeAdjacentConnectionHeightChange( otherArea )

-- Compute the direction towards a target point
CNavArea:ComputeDirection( targetPos )

-- Compute the ground height change at a point
CNavArea:ComputeGroundHeightChange( pos )

-- Connect this area to another navigation area
CNavArea:ConnectTo( otherArea )

-- Check if a point is contained within the navigation area
CNavArea:Contains( pos )

-- Disconnect this area from another navigation area
CNavArea:Disconnect( otherArea )

-- Draw the navigation area
CNavArea:Draw()

-- Draw the hiding spots within the navigation area
CNavArea:DrawSpots()

```

--------------------------------

### Configure Model Selection with DModelSelect

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Functions for setting up and managing a model selection interface, allowing users to choose from a list of models.

```Lua
DModelSelect:SetHeight(height)
DModelSelect:SetModelList(models)
```

--------------------------------

### GMod Entity: GetAbsVelocity

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517161

Gets the absolute velocity of the entity in world space. Returns a vector.

```Lua
Entity:GetAbsVelocity()
```

--------------------------------

### Garry's Mod API: Debugging and Information Retrieval

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

Offers a suite of functions for debugging code and retrieving information about the game environment, including function call stacks, variable scopes, and hook management.

```lua
debug.getfenv(object)
debug.getinfo(functionOrNumber, what)
debug.getlocal(stackLevel, localIndex)
debug.getupvalue(func, upIndex)
debug.setfenv(object, environment)
debug.sethook(hook, mask, count)
debug.setupvalue(func, upIndex, value)
debug.traceback(err, level)
debug.getregistry()
```

--------------------------------

### GMod Entity: GetBrushPlaneCount

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519166

Gets the number of brush planes associated with the entity. Returns an integer.

```Lua
Entity:GetBrushPlaneCount()
```

--------------------------------

### GMod Entity: GetBrushPlane

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519166

Gets a specific brush plane of the entity. Used for brush-based entities.

```Lua
Entity:GetBrushPlane(planeIndex)
```

--------------------------------

### GMod Documentation Categories

Source: https://wiki.facepunch.com/gmod/GM%3ASetupMove~edit

A categorized list of documentation topics for GMod, covering various aspects of the game's development and functionality.

```lua
2D Rendering Functions
2D Rendering Hooks
3D Rendering Functions
3D Rendering Hooks
Base HUD Element List
Blocked ConCommands
Common Sounds
Common Weapon Models
CS:S Kill Icons
Cursors
Default Ammo Types
Default Effects
Default Fonts
Default Lists
Default Palette
DSP Presets
Entity Callbacks
File Search Paths
Flag Icon List
Global States
Gradients
Half-Life 2 Sounds List
Hint Class List
Lua Hooks Order
Material Flags
Post-Processing Materials
Render Hook Order
Shaders
Silkicons
VGUI and Derma Elements List
```

--------------------------------

### GMod Categories: UI and Elements

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517161

Categorized lists of UI elements and related concepts, including VGUI, Derma, and specific element types.

```lua
Base HUD Element List
Cursors
VGUI and Derma Elements List
Silkicons
```

--------------------------------

### GMod Entity: GetBloodColor

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519166

Gets the blood color of the entity, if applicable. Returns a color value.

```Lua
Entity:GetBloodColor()
```

--------------------------------

### Menu and Menubar Functions in Garry's Mod

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A554509

Functions for recording menu frames and initializing menubar elements.

```Lua
RecordFrame()
Init()
IsParent()
ParentTo()
```

--------------------------------

### GMod Entity: GetAnimTimeInterval

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519166

Gets the time interval for the current animation sequence. Returns a float.

```Lua
Entity:GetAnimTimeInterval()
```

--------------------------------

### GMod Entity: GetAngles

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519166

Gets the current world-space angles of the entity. Returns a QAngles object.

```Lua
Entity:GetAngles()
```

--------------------------------

### GMod Entity: GetAbsVelocity

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519166

Gets the absolute velocity of the entity in world space. Returns a vector.

```Lua
Entity:GetAbsVelocity()
```

--------------------------------

### Garry's Mod Wiki API - Start Function

Source: https://wiki.facepunch.com/gmod/Tool%3AGetHelpText~history

Function to initiate a process or action.

```APIDOC
## Start Function API

### Description
Initiates a specific process or action within the game environment.

### Endpoint
- Start
```

--------------------------------

### NPC Get Known Enemy Count

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519166

Returns the number of enemies the NPC currently knows about.

```Lua
GetKnownEnemyCount(
```

--------------------------------

### Garry's Mod Sound Playback

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Functions for playing sounds, emitting sentences, and getting sound durations in Garry's Mod.

```Lua
CreateSound( entity, filename )
EmitSentence( sentence, origin, volume, soundLevel, pitch, delay )
EmitSound( filename, origin, volume, soundLevel, pitch, delay )
Sound( filename )
SoundDuration( filename )
```

--------------------------------

### GMod Entity: GetBrushPlaneCount

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517283

Gets the number of brush planes associated with the entity. Returns an integer.

```Lua
Entity:GetBrushPlaneCount()
```

--------------------------------

### CNavArea Class Methods

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

Provides methods for interacting with navigation areas, including adding attributes, drawing, and managing connections.

```lua
-- Add attributes to the navigation area
CNavArea:AddAttributes( attributes )

-- Add a hiding spot to the navigation area
CNavArea:AddHidingSpot( spot )

-- Add the area to the closed list for pathfinding
CNavArea:AddToClosedList()

-- Add the area to the open list for pathfinding
CNavArea:AddToOpenList()

-- Clear the search lists (open and closed) for the area
CNavArea:ClearSearchLists()

-- Compute the height change between adjacent areas
CNavArea:ComputeAdjacentConnectionHeightChange( otherArea )

-- Compute the direction towards a target point
CNavArea:ComputeDirection( targetPos )

-- Compute the ground height change at a point
CNavArea:ComputeGroundHeightChange( pos )

-- Connect this area to another navigation area
CNavArea:ConnectTo( otherArea )

-- Check if a point is contained within the navigation area
CNavArea:Contains( pos )

-- Disconnect this area from another navigation area
CNavArea:Disconnect( otherArea )

-- Draw the navigation area
CNavArea:Draw()

-- Draw the hiding spots within the navigation area
CNavArea:DrawSpots()

```

--------------------------------

### Entity Input and Output

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A561175

Functions for handling entity inputs and outputs, allowing for event-driven interactions.

```lua
Input()
Output()
```

--------------------------------

### GMod Categories: UI and Elements

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519490

Categorized lists of UI elements and related concepts, including VGUI, Derma, and specific element types.

```lua
Base HUD Element List
Cursors
VGUI and Derma Elements List
Silkicons
```

--------------------------------

### GMod Entity: GetBrushPlane

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517283

Gets a specific brush plane of the entity. Used for brush-based entities.

```Lua
Entity:GetBrushPlane(planeIndex)
```

--------------------------------

### GMod Categories: Content and Assets

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517161

Categorized lists related to game content, such as kill icons, fonts, and models.

```lua
CS:S Kill Icons
Default Fonts
Common Weapon Models
Flag Icon List
```

--------------------------------

### GMod Entity: GetBloodColor

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517283

Gets the blood color of the entity, if applicable. Returns a color value.

```Lua
Entity:GetBloodColor()
```

--------------------------------

### Garry's Mod API: Engine Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

Interacts with the Garry's Mod engine, managing game modes, addons, demos, and video settings. It also provides access to frame timing and server information.

```lua
engine.AbsoluteFrameTime()
engine.ServerFrameTime()
engine.TickCount()
engine.TickInterval()
engine.GetAddons()
engine.GetGamemodes()
engine.GetGames()
engine.GetUserContent()
engine.IsPlayingDemo()
engine.IsRecordingDemo()
engine.GetDemoPlaybackStartTick()
engine.GetDemoPlaybackTick()
engine.GetDemoPlaybackTimeScale()
engine.GetDemoPlaybackTotalTicks()
engine.OpenDupe(filename)
engine.WriteDupe(filename, data)
engine.WriteSave(filename, data)
engine.SetMounted(addonName, mounted)
engine.ActiveGamemode()
engine.CloseServer()
engine.LightStyle(index, style)
engine.VideoSettings(settings)
```

--------------------------------

### Entity Lifecycle and Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Functions for managing the lifecycle of entities, including spawning, removing, and respawning.

```lua
GibBreakClient()
GibBreakServer()
InitializeAsClientEntity()
InstallDataTable()
InvalidateBoneCache()
IsDormant()
IsInWorld()
IsLagCompensated()
IsMarkedForDeletion()
IsNextBot()
IsNPC()
IsPlayer()
IsRagdoll()
IsScripted()
IsSequenceFinished()
IsSolid()
IsValid()
IsValidLayer()
IsVehicle()
IsWeapon()
IsWidget()
IsWorld()
MakePhysicsObjectAShadow()
MarkShadowAsDirty()
PhysicsDestroy()
PhysicsFromMesh()
PhysicsInit()
PhysicsInitBox()
PhysicsInitConvex()
PhysicsInitMultiConvex()
PhysicsInitShadow()
PhysicsInitSphere()
PhysicsInitStatic()
PhysWake()
PlayScene()
PrecacheGibs()
RagdollSolve()
RagdollStopControlling()
RagdollUpdatePhysics()
Remove()
RemoveAllDecals()
RemoveAllGestures()
RemoveCallback()
RemoveCallOnRemove()
RemoveEffects()
RemoveEFlags()
RemoveFlags()
RemoveFromMotionController()
RemoveGesture()
RemoveInternalConstraint()
RemoveSolidFlags()
RemoveSpawnFlags()
ResetSequence()
ResetSequenceInfo()
Respawn()
RestartGesture()
RestoreNetworkVars()
SendViewModelMatchingSequence()
SetAbsVelocity()
SetAnimation()
SetAnimTime()
SetAttachment()
SetBloodColor()
SetBodygroup()
SetBodyGroups()
SetBoneController()
SetBoneMatrix()
SetBonePosition()
SetCollisionBounds()
SetCollisionBoundsWS()
SetCollisionGroup()
SetColor()
SetColor4Part()
SetCreator()
SetCustomCollisionCheck()
SetCycle()
SetDTAngle()
SetDTBool()
SetDTEntity()
SetDTFloat()
SetDTInt()
SetDTString()
SetDTVector()
SetElasticity()
SetEntity()
SetEyeTarget()
SetFlexScale()
SetFlexWeight()
SetFriction()
SetGravity()
SetGroundEntity()
SetHealth()
SetHitboxSet()
SetIK()
SetKeyValue()
SetLagCompensated()
SetLayerBlendIn()
SetLayerBlendOut()
SetLayerCycle()
SetLayerDuration()
SetLayerLooping()
SetLayerPlaybackRate()
SetLayerPriority()
SetLayerSequence()
SetLayerWeight()
SetLegacyTransform()
SetLightingOriginEntity()
SetLocalAngles()
SetLocalAngularVelocity()
SetLocalPos()
SetLocalVelocity()
SetLOD()
SetMaterial()
SetMaxHealth()
SetMaxYawSpeed()
SetModel()
SetModelName()
SetModelScale()
SetMoveCollide()
SetMoveParent()
SetMoveType()
SetName()
SetNetworkAngles()
SetNetworked2Angle()
SetNetworked2Bool()
SetNetworked2Entity()
SetNetworked2Float()
SetNetworked2Int()
SetNetworked2String()
SetNetworked2Var()
SetNetworked2VarProxy()
SetNetworked2Vector()
SetNetworkedAngle()
SetNetworkedBool()
SetNetworkedEntity()
SetNetworkedFloat()
SetNetworkedInt()
SetNetworkedNumber()
SetNetworkedString()
```

--------------------------------

### GMod Entity: GetAnimTimeInterval

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517283

Gets the time interval for the current animation sequence. Returns a float.

```Lua
Entity:GetAnimTimeInterval()
```

--------------------------------

### GMod Entity: GetAngles

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517283

Gets the current world-space angles of the entity. Returns a QAngles object.

```Lua
Entity:GetAngles()
```

--------------------------------

### Garry's Mod UI Elements

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517162

Functions for creating and managing UI elements like labels and context menus in Garry's Mod.

```Lua
Label( text, parent )
CreateContextMenu( panel )
```

--------------------------------

### GMod Entity: GetAbsVelocity

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517283

Gets the absolute velocity of the entity in world space. Returns a vector.

```Lua
Entity:GetAbsVelocity()
```

--------------------------------

### Menu and Menubar Functions in Garry's Mod

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A526509

Functions for recording menu frames and initializing menubar elements.

```Lua
RecordFrame()
Init()
IsParent()
ParentTo()
```

--------------------------------

### Start Depth of Field Effect

Source: https://wiki.facepunch.com/gmod/NPC%3AGive~history

Starts a Depth of Field (DoF) effect on an entity with specified parameters.

```Lua
DOF_Start( ent, params )

```

--------------------------------

### UI DCollapsibleCategory Initial Setup

Source: https://wiki.facepunch.com/gmod/enums/EFL

Functions for the initial setup of a DCollapsibleCategory, such as setting its starting height and managing list items.

```Lua
DCollapsibleCategory.SetStartHeight()
DCollapsibleCategory.UpdateAltLines()

```

--------------------------------

### Entity Networking and Data Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A554509

Functions related to how entity data is synchronized across the network. This includes setting and getting networked variables and handling network updates.

```lua
GetSaveTable()
InstallDataTable()
NetworkVar()
NetworkVarElement()
NetworkVarNotify()
RestoreNetworkVars()
SetCreator()
SetDTBool()
SetDTEntity()
SetDTFloat()
SetDTInt()
SetDTString()
SetDTVector()
SetEntity()
SetKeyValue()
SetLagCompensated()
SetNetworkAngles()
SetNetworked2Angle()
SetNetworked2Bool()
SetNetworked2Entity()
SetNetworked2Float()
SetNetworked2Int()
SetNetworked2String()
SetNetworked2Vector()
SetNetworkedAngle()
SetNetworkedBool()
SetNetworkedEntity()
SetNetworkedFloat()
SetNetworkedInt()
SetNetworkedNumber()
SetNetworkedString()
```

--------------------------------

### PhysEnv Module

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A552474

Functions for interacting with the physics environment.

```APIDOC
## physenv.AddSurfaceData

### Description
Adds surface data to the physics environment.

### Method
N/A

### Endpoint
N/A

## physenv.GetAirDensity

### Description
Gets the current air density.

### Method
N/A

### Endpoint
N/A

## physenv.GetGravity

### Description
Gets the current gravity value.

### Method
N/A

### Endpoint
N/A

## physenv.GetLastSimulationTime

### Description
Gets the time of the last physics simulation.

### Method
N/A

### Endpoint
N/A

## physenv.GetPerformanceSettings

### Description
Gets the current physics performance settings.

### Method
N/A

### Endpoint
N/A

## physenv.GetPhysicsPaused

### Description
Checks if the physics simulation is paused.

### Method
N/A

### Endpoint
N/A

## physenv.SetAirDensity

### Description
Sets the air density for the physics environment.

### Method
N/A

### Endpoint
N/A

## physenv.SetGravity

### Description
Sets the gravity for the physics environment.

### Method
N/A

### Endpoint
N/A

## physenv.SetPerformanceSettings

### Description
Sets the performance settings for the physics environment.

### Method
N/A

### Endpoint
N/A

## physenv.SetPhysicsPaused

### Description
Pauses or unpauses the physics simulation.

### Method
N/A

### Endpoint
N/A
```

--------------------------------

### Garry's Mod API: Debugging and Information Retrieval

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A513972

Offers a suite of functions for debugging code and retrieving information about the game environment, including function call stacks, variable scopes, and hook management.

```lua
debug.getfenv(object)
debug.getinfo(functionOrNumber, what)
debug.getlocal(stackLevel, localIndex)
debug.getupvalue(func, upIndex)
debug.setfenv(object, environment)
debug.sethook(hook, mask, count)
debug.setupvalue(func, upIndex, value)
debug.traceback(err, level)
debug.getregistry()
```

--------------------------------

### CEffectData Get Start Position

Source: https://wiki.facepunch.com/gmod/Player%3AGetCurrentCommand~edit

Retrieves the start Vector of the CEffectData, often used for projectile effects.

```lua
-- Assuming 'effectData' is a valid CEffectData object
-- local effectData = CEffectData()
local startVector = effectData:GetStart()
```

--------------------------------

### Get CEffectData Start Position in Lua

Source: https://wiki.facepunch.com/gmod/Panel%3ASetHTML~edit

Retrieves the starting position of a projectile or effect from a CEffectData object.

```lua
CEffectData:GetStart()
```

--------------------------------

### Get Developer Guides

Source: https://wiki.facepunch.com/gmod/Panel%3AInvalidateLayout~history

Retrieves a list of developer guide categories and their associated topics from the Garry's Mod Wiki.

```APIDOC
## GET /websites/wiki_facepunch_gmod/developer_guides

### Description
Fetches a categorized list of developer guides available on the Garry's Mod Wiki.

### Method
GET

### Endpoint
/websites/wiki_facepunch_gmod/developer_guides

### Parameters
#### Query Parameters
- **category** (string) - Optional - Filter guides by a specific category (e.g., "Lua Basics", "Entities").

### Request Example
```json
{
  "request": "GET /websites/wiki_facepunch_gmod/developer_guides?category=Lua Basics"
}
```

### Response
#### Success Response (200)
- **categories** (array) - An array of developer guide categories.
  - **category_name** (string) - The name of the category.
  - **topics** (array) - A list of topics within the category.
    - **topic_name** (string) - The name of the topic.

#### Response Example
```json
{
  "categories": [
    {
      "category_name": "Lua Basics",
      "topics": [
        "Basics - Getting Started",
        "Concepts - Variables"
      ]
    },
    {
      "category_name": "Entities",
      "topics": [
        "Creating Custom Entities/Entity",
        "Scripted Entities"
      ]
    }
  ]
}
```
```

--------------------------------

### OS Module

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A552474

Functions for interacting with the operating system's time.

```APIDOC
## os.clock

### Description
Returns the current CPU time used by the program.

### Method
N/A

### Endpoint
N/A

## os.date

### Description
Returns the current date and time.

### Method
N/A

### Endpoint
N/A

## os.difftime

### Description
Calculates the difference between two dates.

### Method
N/A

### Endpoint
N/A

## os.time

### Description
Returns the current time as a number.

### Method
N/A

### Endpoint
N/A
```

--------------------------------

### Garry's Mod API: Engine Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A513972

Interacts with the Garry's Mod engine, managing game modes, addons, demos, and video settings. It also provides access to frame timing and server information.

```lua
engine.AbsoluteFrameTime()
engine.ServerFrameTime()
engine.TickCount()
engine.TickInterval()
engine.GetAddons()
engine.GetGamemodes()
engine.GetGames()
engine.GetUserContent()
engine.IsPlayingDemo()
engine.IsRecordingDemo()
engine.GetDemoPlaybackStartTick()
engine.GetDemoPlaybackTick()
engine.GetDemoPlaybackTimeScale()
engine.GetDemoPlaybackTotalTicks()
engine.OpenDupe(filename)
engine.WriteDupe(filename, data)
engine.WriteSave(filename, data)
engine.SetMounted(addonName, mounted)
engine.ActiveGamemode()
engine.CloseServer()
engine.LightStyle(index, style)
engine.VideoSettings(settings)
```

--------------------------------

### Get Player Guides

Source: https://wiki.facepunch.com/gmod/Panel%3AInvalidateLayout~history

Retrieves a list of player guide categories and their associated topics from the Garry's Mod Wiki.

```APIDOC
## GET /websites/wiki_facepunch_gmod/player_guides

### Description
Fetches a categorized list of player guides available on the Garry's Mod Wiki.

### Method
GET

### Endpoint
/websites/wiki_facepunch_gmod/player_guides

### Parameters
#### Query Parameters
- **category** (string) - Optional - Filter guides by a specific category (e.g., "Addons", "Game Modes").

### Request Example
```json
{
  "request": "GET /websites/wiki_facepunch_gmod/player_guides?category=Addons"
}
```

### Response
#### Success Response (200)
- **categories** (array) - An array of player guide categories.
  - **category_name** (string) - The name of the category.
  - **topics** (array) - A list of topics within the category.
    - **topic_name** (string) - The name of the topic.

#### Response Example
```json
{
  "categories": [
    {
      "category_name": "Addons",
      "topics": [
        "Addons",
        "Addons Menu",
        "Addons Usage"
      ]
    },
    {
      "category_name": "Game Modes",
      "topics": [
        "DarkRP",
        "Murder"
      ]
    }
  ]
}
```
```

--------------------------------

### GMod Lua: Get Search Results

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A554509

Retrieves search results from registered providers based on a query string.

```lua
search.GetResults( query )
```

--------------------------------

### DListView Methods

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519166

Comprehensive methods for DListViews, covering column management, line manipulation, sorting, and selection.

```Lua
DListView:DoDoubleClick()
DListView:OnRowRightClick()
DListView:OnRowSelected()
DListView:AddColumn()
DListView:AddLine()
DListView:ClearSelection()
DListView:ColumnWidth()
DListView:DataLayout()
DListView:DisableScrollbar()
DListView:FixColumnsLayout()
DListView:GetCanvas()
DListView:GetDataHeight()
DListView:GetDirty()
DListView:GetHeaderHeight()
DListView:GetHideHeaders()
DListView:GetInnerTall()
DListView:GetLine()
DListView:GetLines()
DListView:GetMultiSelect()
DListView:GetSelected()
DListView:GetSelectedLine()
DListView:GetSortable()
DListView:GetSortedID()
DListView:OnClickLine()
DListView:OnRequestResize()
DListView:RemoveLine()
DListView:SelectFirstItem()
DListView:SelectItem()
DListView:SetDataHeight()
DListView:SetDirty()
DListView:SetHeaderHeight()
DListView:SetHideHeaders()
DListView:SetMultiSelect()
DListView:SetSortable()
DListView:SortByColumn()
DListView:SortByColumns()
```

--------------------------------

### CEffectData: Get Start Position

Source: https://wiki.facepunch.com/gmod/Panel%3AInsertClickableTextEnd~edit

Retrieves the starting position of an effect, often used for projectiles or traces.

```lua
local effectData = CEffectData()
-- ... set effect data ...
local startPos = effectData:GetStart() --> Vector(x, y, z)
```

--------------------------------

### Properties Module

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A552474

Functions for managing entity properties.

```APIDOC
## properties.List

### Description
Lists available properties.

### Method
N/A

### Endpoint
N/A

## properties.Add

### Description
Adds a property to an entity.

### Method
N/A

### Endpoint
N/A

## properties.CanBeTargeted

### Description
Checks if an entity can be targeted.

### Method
N/A

### Endpoint
N/A

## properties.GetHovered

### Description
Gets the currently hovered entity.

### Method
N/A

### Endpoint
N/A

## properties.OnScreenClick

### Description
Callback for when an entity is clicked on screen.

### Method
N/A

### Endpoint
N/A

## properties.OpenEntityMenu

### Description
Opens the properties menu for an entity.

### Method
N/A

### Endpoint
N/A

## properties.Remove

### Description
Removes a property from an entity.

### Method
N/A

### Endpoint
N/A
```

--------------------------------

### GMod Lua: Get Search Results

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519166

Retrieves search results from registered providers based on a query string.

```lua
search.GetResults( query )
```

--------------------------------

### Rendering Functions: Get View Setup

Source: https://wiki.facepunch.com/gmod/WEAPON%3AKeyValue~history

Function to retrieve the current view setup information.

```lua
local view = render.GetViewSetup()
```

--------------------------------

### Get CEffectData Start Position

Source: https://wiki.facepunch.com/gmod/TextEntry%3AOnKeyCodeTyped~history

Retrieves the starting position of a projectile or effect, if applicable, from the CEffectData object.

```lua
-- Assuming ed is a valid CEffectData object
local startPos = ed:GetStart()
print(startPos)
```

--------------------------------

### GMod Lua: Query Server List

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A528523

Initiates a query to find available game servers based on specified criteria.

```lua
serverlist.Query( filter, callback )
```

--------------------------------

### Notification API

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A528523

Functions for handling in-game notifications.

```APIDOC
## Notification API

### Description
Manages in-game notifications, allowing for adding legacy notifications, progress updates, and killing existing notifications.

### Endpoints
- **notification.AddLegacy**: Adds a legacy-style notification.
- **notification.AddProgress**: Adds a progress notification.
- **notification.Kill**: Removes or dismisses a notification.
```

--------------------------------

### CEffectData Get Start Point

Source: https://wiki.facepunch.com/gmod/Task%3AIsFNameType~edit

Retrieves the starting point of an effect. Used for effects with a defined trajectory.

```lua
CEffectData:GetStart()
```

--------------------------------

### Garry's Mod UI Panel and Input Handling

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A561175

Functions for creating and managing UI panels, handling input events, and displaying tooltips in Garry's Mod.

```Lua
CreateContextMenu( panel )
FindTooltip( panel )
Label( text, parent )
RegisterDermaMenuForClose( panel )
RemoveTooltip( panel )
SetClipboardText( text )
StartTooltip( panel, text )

```

--------------------------------

### NavMesh Module

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

Functions for navigation mesh generation and manipulation.

```APIDOC
## NavMesh Module

### Description
Functions for navigation mesh generation and manipulation.

### Endpoints
- `navmesh.AddWalkableSeed(pos)`
- `navmesh.BeginGeneration()`
- `navmesh.ClearWalkableSeeds()`
- `navmesh.CreateNavArea(pos, radius, height)`
- `navmesh.CreateNavLadder(startPos, endPos, width, height)`
- `navmesh.Find(pos, radius)`
- `navmesh.FindInBox(minPos, maxPos)`
- `navmesh.GetAllNavAreas()`
- `navmesh.GetBlockedAreas()`
- `navmesh.GetEditCursorPosition()`
- `navmesh.GetGroundHeight(pos)`
- `navmesh.GetMarkedArea()`
- `navmesh.GetMarkedLadder()`
- `navmesh.GetNavArea(id)`
- `navmesh.GetNavAreaByID(id)`
- `navmesh.GetNavAreaCount()`
- `navmesh.GetNavLadderByID(id)`
- `navmesh.GetNearestNavArea(pos)`
- `navmesh.GetPlayerSpawnName()`
- `navmesh.IsGenerating()`
- `navmesh.IsLoaded()`
- `navmesh.Load(fileName)`
- `navmesh.Reset()`
- `navmesh.Save(fileName)`
- `navmesh.SetMarkedArea(area)`
- `navmesh.SetMarkedLadder(ladder)`
- `navmesh.SetPlayerSpawnName(name)`
```

--------------------------------

### Get CEffectData start position

Source: https://wiki.facepunch.com/gmod/Entity%3AIsFlagSet~history

Retrieves the starting Vector (position) for a CEffectData instance. Relevant for projectile or trail effects.

```lua
-- Assuming 'effectData' is a valid CEffectData object
-- local startPos = effectData:GetStart()
-- print(startPos)
```

--------------------------------

### Setting Up Visual Studio for Binary Modules

Source: https://wiki.facepunch.com/gmod/Panel%3AGotoTextStart~history

Provides guidance on configuring Visual Studio for C++ development of Garry's Mod binary modules. This includes setting up include paths, library paths, and linking requirements.

```cpp
// This is a conceptual description of Visual Studio project settings,
// not actual C++ code.

/*
Visual Studio Project Configuration for GMod Binary Modules:

1.  **Project Type**: Create a new "Dynamic-Link Library (DLL)" project.

2.  **Configuration Properties -> C/C++ -> General**: 
    *   **Additional Include Directories**: 
        Add the path to your Garry's Mod `lua/includes` folder.
        Example: `C:\\Program Files (x86)\\Steam\\steamapps\\common\\GarrysMod\\garrysmod\\lua\\includes`
        Also add the path to any third-party libraries you are using (e.g., MinHook).

3.  **Configuration Properties -> Linker -> General**: 
    *   **Additional Library Directories**: 
        Add the path to the GMod SDK's binary libraries (if provided) or libraries for your dependencies.
        Example: `C:\\Program Files (x86)\\Steam\\steamapps\\common\\GarrysMod\\garrysmod\\bin` (for core GMod libs if available)

4.  **Configuration Properties -> Linker -> Input**: 
    *   **Additional Dependencies**: 
        Add `GarrysMod.lib` (or equivalent) if you are linking against GMod's import library.
        Add any other necessary library files (e.g., `MinHook.lib`).

5.  **Configuration Properties -> C/C++ -> Preprocessor**: 
    *   **Preprocessor Definitions**: 
        Add `GMOD_MODULE_MyModuleName` (replace `MyModuleName` with your module's name).
        You might also need definitions specific to the GMod SDK or your libraries.

6.  **Output File**: Ensure the output file (`.dll`) is placed in the correct Garry's Mod addons directory structure, typically `garrysmod/addons/<your_addon_name>/lua/bin/<platform>/` (e.g., `win64`). This can often be automated using post-build events.

7.  **Post-Build Event**: 
    *   Configure a post-build command to copy the generated `.dll` file to the appropriate GMod addons folder.
    Example command:
    `xcopy /Y /F "$(TargetPath)" "C:\\Program Files (x86)\\Steam\\steamapps\\common\\GarrysMod\\garrysmod\\addons\\myaddon\\lua\\bin\\win64\\GarrysMod.dll"`
    (Adjust paths as necessary)

8.  **Platform Target**: Ensure your project is targeting the correct architecture (e.g., x64 for 64-bit Garry's Mod).
*/

```

--------------------------------

### GMod Lua: Get Search Results

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517161

Retrieves search results from registered providers based on a query string.

```lua
search.GetResults( query )
```

--------------------------------

### Get CEffectData Start Position

Source: https://wiki.facepunch.com/gmod/GM%3APlayerSwitchFlashlight~edit

Retrieves the starting position of the effect. Relevant for projectile or trail effects.

```lua
CEffectData:GetStart()
```

--------------------------------

### GMod Lua: Get Search Results

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A513972

Retrieves search results from registered providers based on a query string.

```lua
search.GetResults( query )
```

--------------------------------

### Get Developer Guides

Source: https://wiki.facepunch.com/gmod/GM%3APlayerShouldTakeDamage~edit

Retrieves a list of developer guides available on the Garry's Mod Wiki.

```APIDOC
## GET /websites/wiki_facepunch_gmod/developer_guides

### Description
Retrieves a list of developer guides. This endpoint provides access to content aimed at developers and modders.

### Method
GET

### Endpoint
/websites/wiki_facepunch_gmod/developer_guides

### Parameters
#### Query Parameters
- **category** (string) - Optional - Filters guides by a specific category (e.g., "Lua Editors", "Concepts - Tables and Arrays").

### Response
#### Success Response (200)
- **guides** (array) - An array of developer guide titles.

#### Response Example
```json
{
  "guides": [
    "Operators & Aliases",
    "Auto Refresh/HotLoading",
    "Global Variables",
    "Lua Editors",
    "Lua Error Explanation",
    "Lua Folder Structure",
    "Lua Loading Order",
    "References",
    "States / Realms",
    "Understanding AddCSLuaFile and include"
  ]
}
```
```

--------------------------------

### Start Function

Source: https://wiki.facepunch.com/gmod/Structures/SoundData~edit

Initiates a process or connection.

```APIDOC
## Start Function

### Description
Starts a process or connection.

### Method
Start
```

--------------------------------

### Get Player Guides

Source: https://wiki.facepunch.com/gmod/GM%3APlayerShouldTakeDamage~edit

Retrieves a list of player guides available on the Garry's Mod Wiki.

```APIDOC
## GET /websites/wiki_facepunch_gmod/player_guides

### Description
Retrieves a list of player guides. This endpoint can be used to get a general overview of player-focused content.

### Method
GET

### Endpoint
/websites/wiki_facepunch_gmod/player_guides

### Parameters
#### Query Parameters
- **category** (string) - Optional - Filters guides by a specific category (e.g., "Addons", "FAQ").

### Response
#### Success Response (200)
- **guides** (array) - An array of player guide titles.

#### Response Example
```json
{
  "guides": [
    "Addons",
    "Addons Menu",
    "Addons Usage",
    "FAQ",
    "Finding a Multiplayer Game",
    "How To - Physics Gun (Physgun)",
    "Main Menu",
    "Opening The Spawnmenu",
    "Problems Menu",
    "Quick Start",
    "Spawning Props",
    "The Context Menu",
    "Using Tools"
  ]
}
```
```

--------------------------------

### C++ Binary Module: Setting up Visual Studio

Source: https://wiki.facepunch.com/gmod/Entity%3AGetAnimInfo~history

Guides users on configuring Visual Studio for the development of C++ binary modules for Garry's Mod. This includes setting up project properties, include directories, and linker settings.

```text
1. Create a new "Dynamic-Link Library (DLL)" project in Visual Studio.
2. Configure the project properties:
   - C/C++ -> General -> Additional Include Directories: Add the path to your Garry's Mod Lua includes folder (e.g., `path/to/garrysmod/garrysmod/lua/includes`).
   - Linker -> Input -> Additional Dependencies: Add `GarrysMod/bin/GarrysMod.dll` (or the appropriate DLL for your platform).
   - Linker -> System -> SubSystem: Set to "Console".
   - C/C++ -> Code Generation -> Runtime Library: Set to "Multi-threaded DLL (/MD)" or "Multi-threaded Debug DLL (/MDd)".
3. Ensure your output directory is set to the Garry's Mod `garrysmod/lua/bin/` folder for the DLL to be loaded correctly.
4. Implement the required entry points like `GLInitialise` and `GLDeinitialise`.
```

--------------------------------

### Garry's Mod API: Debugging and Information Retrieval

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519490

Offers a suite of functions for debugging code and retrieving information about the game environment, including function call stacks, variable scopes, and hook management.

```lua
debug.getfenv(object)
debug.getinfo(functionOrNumber, what)
debug.getlocal(stackLevel, localIndex)
debug.getupvalue(func, upIndex)
debug.setfenv(object, environment)
debug.sethook(hook, mask, count)
debug.setupvalue(func, upIndex, value)
debug.traceback(err, level)
debug.getregistry()
```

--------------------------------

### Get CEffectData Start Position (Lua)

Source: https://wiki.facepunch.com/gmod/NEXTBOT_Hooks~edit

Retrieves the starting position of an effect from CEffectData. Useful for tracing projectiles.

```lua
CEffectData:GetStart( )
```

--------------------------------

### GMod Categories: Content and Assets

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519490

Categorized lists related to game content, such as kill icons, fonts, and models.

```lua
CS:S Kill Icons
Default Fonts
Common Weapon Models
Flag Icon List
```

--------------------------------

### CEffectData Get Start (Lua)

Source: https://wiki.facepunch.com/gmod/Entity%3AGetAttachment~edit

Retrieves the starting position or point for a projectile or traced effect from CEffectData.

```lua
local effectData = CEffectData()
-- Set some effect data...
effectData:SetStart(Vector(0, 0, 0))
local startPos = effectData:GetStart()
print("Start position:", startPos)
```

--------------------------------

### GMod Lua: Start Beam

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Initiates the drawing of a beam effect between two points. Used for lasers, energy beams, etc.

```lua
render.StartBeam( startPos, endPos, numPoints, width, color )
```

--------------------------------

### OS Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Functions for interacting with the operating system's time and date.

```APIDOC
## OS Functions

### Description
Offers functions to get system time, date, and calculate time differences, interacting with the operating system's clock and date functionalities.

### Methods
- clock
- date
- difftime
- time
```

--------------------------------

### Rendering View Setup and Lighting Control Functions in Facepunch

Source: https://wiki.facepunch.com/gmod/ProjectedTexture%3ASetQuadraticAttenuation~history

Manages the camera's view setup and lighting parameters. This includes getting the current view setup, setting local model lights, and resetting model lighting to default.

```lua
render:GetViewSetup()
render:SetLocalModelLights()
render:ResetModelLighting()
```

--------------------------------

### Garry's Mod API: Engine Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A552474

Interacts with the Garry's Mod engine, managing game modes, addons, demos, and video settings. It also provides access to frame timing and server information.

```lua
engine.AbsoluteFrameTime()
engine.ServerFrameTime()
engine.TickCount()
engine.TickInterval()
engine.GetAddons()
engine.GetGamemodes()
engine.GetGames()
engine.GetUserContent()
engine.IsPlayingDemo()
engine.IsRecordingDemo()
engine.GetDemoPlaybackStartTick()
engine.GetDemoPlaybackTick()
engine.GetDemoPlaybackTimeScale()
engine.GetDemoPlaybackTotalTicks()
engine.OpenDupe(filename)
engine.WriteDupe(filename, data)
engine.WriteSave(filename, data)
engine.SetMounted(addonName, mounted)
engine.ActiveGamemode()
engine.CloseServer()
engine.LightStyle(index, style)
engine.VideoSettings(settings)
```

--------------------------------

### Rendering View Setup and Lighting Functions in Facepunch

Source: https://wiki.facepunch.com/gmod/ProjectedTexture%3ASetQuadraticAttenuation~history

Manages the camera's view setup and lighting parameters. This includes getting the current view setup, setting local model lights, and resetting model lighting to default states.

```lua
render:GetViewSetup()
render:SetLocalModelLights()
render:ResetModelLighting()
```

--------------------------------

### Garry's Mod API: Debugging and Information Retrieval

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517283

Offers a suite of functions for debugging code and retrieving information about the game environment, including function call stacks, variable scopes, and hook management.

```lua
debug.getfenv(object)
debug.getinfo(functionOrNumber, what)
debug.getlocal(stackLevel, localIndex)
debug.getupvalue(func, upIndex)
debug.setfenv(object, environment)
debug.sethook(hook, mask, count)
debug.setupvalue(func, upIndex, value)
debug.traceback(err, level)
debug.getregistry()
```

--------------------------------

### GWEN Functions

Source: https://wiki.facepunch.com/gmod/Player%3AStartWalking~edit

Functions for the GWEN (Graphically Enhanced Widget Network) UI library.

```APIDOC
## GWEN Functions

### Description
Functions for creating and manipulating GWEN UI elements.

### Endpoints
- CreateTextureBorder
- CreateTextureCentered
- CreateTextureNormal
- TextureColor
```

--------------------------------

### Render: Camera and View Setup

Source: https://wiki.facepunch.com/gmod/GM%3AWorkshopStart~edit

Functions for controlling the camera's view setup, including getting the current view setup, setting the depth range, and managing clipping planes.

```lua
render.GetViewSetup()
render.DepthRange(zNear, zFar)
render.PushCustomClipPlane(plane)
render.PopCustomClipPlane()
```

--------------------------------

### DListView Methods

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A552474

Comprehensive methods for DListViews, covering column management, line manipulation, sorting, and selection.

```Lua
DListView:DoDoubleClick()
DListView:OnRowRightClick()
DListView:OnRowSelected()
DListView:AddColumn()
DListView:AddLine()
DListView:ClearSelection()
DListView:ColumnWidth()
DListView:DataLayout()
DListView:DisableScrollbar()
DListView:FixColumnsLayout()
DListView:GetCanvas()
DListView:GetDataHeight()
DListView:GetDirty()
DListView:GetHeaderHeight()
DListView:GetHideHeaders()
DListView:GetInnerTall()
DListView:GetLine()
DListView:GetLines()
DListView:GetMultiSelect()
DListView:GetSelected()
DListView:GetSelectedLine()
DListView:GetSortable()
DListView:GetSortedID()
DListView:OnClickLine()
DListView:OnRequestResize()
DListView:RemoveLine()
DListView:SelectFirstItem()
DListView:SelectItem()
DListView:SetDataHeight()
DListView:SetDirty()
DListView:SetHeaderHeight()
DListView:SetHideHeaders()
DListView:SetMultiSelect()
DListView:SetSortable()
DListView:SortByColumn()
DListView:SortByColumns()
```

--------------------------------

### GMod Lua: Query Server List

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Initiates a query to find available game servers based on specified criteria.

```lua
serverlist.Query( filter, callback )
```

--------------------------------

### Garry's Mod API: Debugging and Information Retrieval

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519166

Offers a suite of functions for debugging code and retrieving information about the game environment, including function call stacks, variable scopes, and hook management.

```lua
debug.getfenv(object)
debug.getinfo(functionOrNumber, what)
debug.getlocal(stackLevel, localIndex)
debug.getupvalue(func, upIndex)
debug.setfenv(object, environment)
debug.sethook(hook, mask, count)
debug.setupvalue(func, upIndex, value)
debug.traceback(err, level)
debug.getregistry()
```

--------------------------------

### Control Size to Contents with DSizeToContents

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A528523

Functions for setting and getting the X and Y dimensions of an element based on its content.

```Lua
DSizeToContents:GetSizeX()
DSizeToContents:GetSizeY()
DSizeToContents:SetSizeX(size)
DSizeToContents:SetSizeY(size)
```

--------------------------------

### Menu and Menubar Functions in Garry's Mod

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517162

Functions for recording menu frames and initializing menubar elements.

```Lua
RecordFrame()
Init()
IsParent()
ParentTo()
```

--------------------------------

### Get Decimals for Float Property with DProperty_Float

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A528523

Retrieves the number of decimal places for a float property input.

```Lua
DProperty_Float:GetDecimals()
```

--------------------------------

### Control Progress Bars with DProgress

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A528523

Functions for setting and getting the progress fraction of a progress bar element.

```Lua
DProgress:GetFraction()
DProgress:SetFraction(fraction)
```

--------------------------------

### CNavArea Class Methods

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517162

Provides methods for interacting with navigation areas, including adding attributes, drawing, and managing connections.

```lua
-- Add attributes to the navigation area
CNavArea:AddAttributes( attributes )

-- Add a hiding spot to the navigation area
CNavArea:AddHidingSpot( spot )

-- Add the area to the closed list for pathfinding
CNavArea:AddToClosedList()

-- Add the area to the open list for pathfinding
CNavArea:AddToOpenList()

-- Clear the search lists (open and closed) for the area
CNavArea:ClearSearchLists()

-- Compute the height change between adjacent areas
CNavArea:ComputeAdjacentConnectionHeightChange( otherArea )

-- Compute the direction towards a target point
CNavArea:ComputeDirection( targetPos )

-- Compute the ground height change at a point
CNavArea:ComputeGroundHeightChange( pos )

-- Connect this area to another navigation area
CNavArea:ConnectTo( otherArea )

-- Check if a point is contained within the navigation area
CNavArea:Contains( pos )

-- Disconnect this area from another navigation area
CNavArea:Disconnect( otherArea )

-- Draw the navigation area
CNavArea:Draw()

-- Draw the hiding spots within the navigation area
CNavArea:DrawSpots()

```

--------------------------------

### Garry's Mod API: Debugging and Information Retrieval

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517161

Offers a suite of functions for debugging code and retrieving information about the game environment, including function call stacks, variable scopes, and hook management.

```lua
debug.getfenv(object)
debug.getinfo(functionOrNumber, what)
debug.getlocal(stackLevel, localIndex)
debug.getupvalue(func, upIndex)
debug.setfenv(object, environment)
debug.sethook(hook, mask, count)
debug.setupvalue(func, upIndex, value)
debug.traceback(err, level)
debug.getregistry()
```

--------------------------------

### Control Size to Contents with DSizeToContents

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A513972

Functions for setting and getting the X and Y dimensions of an element based on its content.

```Lua
DSizeToContents:GetSizeX()
DSizeToContents:GetSizeY()
DSizeToContents:SetSizeX(size)
DSizeToContents:SetSizeY(size)
```

--------------------------------

### Gmod Get Tracer Origin

Source: https://wiki.facepunch.com/gmod/GM%3AWorkshopSubscriptionsProgress~history

Function to get the starting position for weapon tracers.

```Gmod Lua
GetTracerOrigin
```

--------------------------------

### CEffectData: Get Start Position in Lua

Source: https://wiki.facepunch.com/gmod/Panel%3ASetVisible~history

Retrieves the starting position of a projectile or effect.

```lua
-- Assuming effectData is a valid CEffectData object
local startPos = effectData:GetStart()
print( startPos.x, startPos.y, startPos.z )
```

--------------------------------

### Control Size to Contents with DSizeToContents

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519166

Functions for setting and getting the X and Y dimensions of an element based on its content.

```Lua
DSizeToContents:GetSizeX()
DSizeToContents:GetSizeY()
DSizeToContents:SetSizeX(size)
DSizeToContents:SetSizeY(size)
```

--------------------------------

### Entity Setup and Animation

Source: https://wiki.facepunch.com/gmod/Opening_The_Spawnmenu~history

Functions for setting up entity bones and phoneme mappings.

```lua
SetupBones(entity)
SetupPhonemeMappings(entity)
```

--------------------------------

### Math API

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Provides a comprehensive set of mathematical functions, including easing, trigonometry, and random number generation.

```APIDOC
## ease.InBack

### Description
Applies an ease-in-back function.

### Method
N/A

### Endpoint
N/A

## ease.InBounce

### Description
Applies an ease-in-bounce function.

### Method
N/A

### Endpoint
N/A

## ease.InCirc

### Description
Applies an ease-in-circular function.

### Method
N/A

### Endpoint
N/A

## ease.InCubic

### Description
Applies an ease-in-cubic function.

### Method
N/A

### Endpoint
N/A

## ease.InElastic

### Description
Applies an ease-in-elastic function.

### Method
N/A

### Endpoint
N/A

## ease.InExpo

### Description
Applies an ease-in-exponential function.

### Method
N/A

### Endpoint
N/A

## ease.InOutBack

### Description
Applies an ease-in-out-back function.

### Method
N/A

### Endpoint
N/A

## ease.InOutBounce

### Description
Applies an ease-in-out-bounce function.

### Method
N/A

### Endpoint
N/A

## ease.InOutCirc

### Description
Applies an ease-in-out-circular function.

### Method
N/A

### Endpoint
N/A

## ease.InOutCubic

### Description
Applies an ease-in-out-cubic function.

### Method
N/A

### Endpoint
N/A

## ease.InOutElastic

### Description
Applies an ease-in-out-elastic function.

### Method
N/A

### Endpoint
N/A

## ease.InOutExpo

### Description
Applies an ease-in-out-exponential function.

### Method
N/A

### Endpoint
N/A

## ease.InOutQuad

### Description
Applies an ease-in-out-quadratic function.

### Method
N/A

### Endpoint
N/A

## ease.InOutQuart

### Description
Applies an ease-in-out-quartic function.

### Method
N/A

### Endpoint
N/A

## ease.InOutQuint

### Description
Applies an ease-in-out-quintic function.

### Method
N/A

### Endpoint
N/A

## ease.InOutSine

### Description
Applies an ease-in-out-sinusoidal function.

### Method
N/A

### Endpoint
N/A

## ease.InQuad

### Description
Applies an ease-in-quadratic function.

### Method
N/A

### Endpoint
N/A

## ease.InQuart

### Description
Applies an ease-in-quartic function.

### Method
N/A

### Endpoint
N/A

## ease.InQuint

### Description
Applies an ease-in-quintic function.

### Method
N/A

### Endpoint
N/A

## ease.InSine

### Description
Applies an ease-in-sinusoidal function.

### Method
N/A

### Endpoint
N/A

## ease.OutBack

### Description
Applies an ease-out-back function.

### Method
N/A

### Endpoint
N/A

## ease.OutBounce

### Description
Applies an ease-out-bounce function.

### Method
N/A

### Endpoint
N/A

## ease.OutCirc

### Description
Applies an ease-out-circular function.

### Method
N/A

### Endpoint
N/A

## ease.OutCubic

### Description
Applies an ease-out-cubic function.

### Method
N/A

### Endpoint
N/A

## ease.OutElastic

### Description
Applies an ease-out-elastic function.

### Method
N/A

### Endpoint
N/A

## ease.OutExpo

### Description
Applies an ease-out-exponential function.

### Method
N/A

### Endpoint
N/A

## ease.OutQuad

### Description
Applies an ease-out-quadratic function.

### Method
N/A

### Endpoint
N/A

## ease.OutQuart

### Description
Applies an ease-out-quartic function.

### Method
N/A

### Endpoint
N/A

## ease.OutQuint

### Description
Applies an ease-out-quintic function.

### Method
N/A

### Endpoint
N/A

## ease.OutSine

### Description
Applies an ease-out-sinusoidal function.

### Method
N/A

### Endpoint
N/A

## huge

### Description
Returns a very large number.

### Method
N/A

### Endpoint
N/A

## pi

### Description
Returns the value of pi.

### Method
N/A

### Endpoint
N/A

## tau

### Description
Returns the value of tau.

### Method
N/A

### Endpoint
N/A

## abs

### Description
Returns the absolute value of a number.

### Method
N/A

### Endpoint
N/A

## acos

### Description
Returns the arccosine of a number.

### Method
N/A

### Endpoint
N/A

## AngleDifference

### Description
Calculates the difference between two angles.

### Method
N/A

### Endpoint
N/A

## Approach

### Description
Approaches a target value.

### Method
N/A

### Endpoint
N/A

## ApproachAngle

### Description
Approaches a target angle.

### Method
N/A

### Endpoint
N/A

## asin

### Description
Returns the arcsine of a number.

### Method
N/A

### Endpoint
N/A

## atan

### Description
Returns the arctangent of a number.

### Method
N/A

### Endpoint
N/A

## atan2

### Description
Returns the arctangent of the quotient of its arguments.

### Method
N/A

### Endpoint
N/A

## BinToInt

### Description
Converts a binary string to an integer.

### Method
N/A

### Endpoint
N/A

## BSSplinePoint

### Description
Calculates a point on a Bezier spline.

### Method
N/A

### Endpoint
N/A

## calcBSplineN

### Description
Calculates a point on a B-spline.

### Method
N/A

### Endpoint
N/A

## ceil

### Description
Returns the smallest integer greater than or equal to a number.

### Method
N/A

### Endpoint
N/A

## CHSpline

### Description
Calculates a point on a Catmull-Rom spline.

### Method
N/A

### Endpoint
N/A

## Clamp

### Description
Clamps a value within a specified range.

### Method
N/A

### Endpoint
N/A

## cos

### Description
Returns the cosine of an angle.

### Method
N/A

### Endpoint
N/A

## cosh

### Description
Returns the hyperbolic cosine of a number.

### Method
N/A

### Endpoint
N/A

## CubicBezier

### Description
Calculates a point on a cubic Bezier curve.

### Method
N/A

### Endpoint
N/A

## deg

### Description
Converts radians to degrees.

### Method
N/A

### Endpoint
N/A

## Dist

### Description

```

--------------------------------

### Get Decimals for Float Property with DProperty_Float

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519166

Retrieves the number of decimal places for a float property input.

```Lua
DProperty_Float:GetDecimals()
```

--------------------------------

### GWEN UI Utility and Control Functions

Source: https://wiki.facepunch.com/gmod/GM%3AInitialize~edit

Miscellaneous utility functions for GWEN, including loading controls, executing code, managing focus, and interacting with the browser.

```Lua
Exec()
Find()
GetClassName()
GetHTMLMaterial()
GetDockMargin()
GetDockPadding()
GetFont()
GetHTMLMaterial()
GetSkin()
GetTable()
GetTooltip()
GetTooltipDelay()
GetTooltipPanel()
GetValidReceiverSlot()
GetValue()
GoBack()
GoForward()
GoToHistoryOffset()
GotoTextEnd()
GotoTextStart()
GWEN_SetCheckboxText()
GWEN_SetControlName()
GWEN_SetDock()
GWEN_SetHorizontalAlign()
GWEN_SetMargin()
GWEN_SetMax()
GWEN_SetMin()
GWEN_SetPosition()
GWEN_SetSize()
GWEN_SetText()
Hide()
InvalidateLayout()
IsLoading()
IsMarkedForDeletion()
IsPopup()
IsSelectable()
IsSelected()
IsWorldClicker()
LerpPositions()
LoadControlsFromFile()
LoadControlsFromString()
LoadGWENFile()
LoadGWENString()
LoadTGAImage()
LocalCursorPos()
LocalToScreen()
MoveToAfter()
NewAnimation()
NewObject()
NewObjectCallback()
OpenURL()
ParentToHUD()
Paste()
PositionLabel()
Prepare()
Queue()
RebuildSpawnIcon()
RebuildSpawnIconEx()
Refresh()
Remove()
ResetAllFades()
RunJavascript()
SaveUndoState()
ScreenToLocal()
SelectAll()
SelectAllOnFocus()
SelectAllText()
SelectNone()
SetAllowNonAsciiCharacters()
SetAnimationEnabled()
SetDrawOnTop()
SetFocusTopLevel()
SetHeight()
SetKeyBoardInputEnabled()
SetMinimumSize()
SetOpenLinksExternally()
SetPlayer()
SetRenderInScreenshots()
SetSelectable()
SetSelected()
SetSpawnIcon()
SetSteamID()
SetTabPosition()
SetTerm()
SetTextInset()
SetTextSelectionColors()
SetToFullHeight()
SetTooltip()
SetTooltipDelay()
SetTooltipPanel()
SetTooltipPanelOverride()
SetUnderlineFont()
SetURL()
SetVerticalScrollbarEnabled()
SetWide()
SetWidth()
SetWorldClicker()
SetX()
SetY()
SetZPos()
SizeTo()
SlideDown()
SlideUp()
Stop()
StopLoading()
ToggleSelection()
Undo()
UnselectAll()
```

--------------------------------

### Control Progress Bars with DProgress

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519166

Functions for setting and getting the progress fraction of a progress bar element.

```Lua
DProgress:GetFraction()
DProgress:SetFraction(fraction)
```

--------------------------------

### Control Size to Contents with DSizeToContents

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519166

Functions for setting and getting the X and Y dimensions of an element based on its content.

```Lua
DSizeToContents:GetSizeX()
DSizeToContents:GetSizeY()
DSizeToContents:SetSizeX(size)
DSizeToContents:SetSizeY(size)
```

--------------------------------

### GMod Documentation Categories

Source: https://wiki.facepunch.com/gmod/GM%3ASetupWorldFog~edit

A categorized list of documentation topics for GMod, covering various aspects of the game's development and functionality.

```lua
2D Rendering Functions
2D Rendering Hooks
3D Rendering Functions
3D Rendering Hooks
Base HUD Element List
Blocked ConCommands
Common Sounds
Common Weapon Models
CS:S Kill Icons
Cursors
Default Ammo Types
Default Effects
Default Fonts
Default Lists
Default Palette
DSP Presets
Entity Callbacks
File Search Paths
Flag Icon List
Global States
Gradients
Half-Life 2 Sounds List
Hint Class List
Lua Hooks Order
Material Flags
Post-Processing Materials
Render Hook Order
Shaders
Silkicons
VGUI and Derma Elements List
```

--------------------------------

### Get Decimals for Float Property with DProperty_Float

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519166

Retrieves the number of decimal places for a float property input.

```Lua
DProperty_Float:GetDecimals()
```

--------------------------------

### Math Functions

Source: https://wiki.facepunch.com/gmod/Tool%3AStartGhostEntity~edit

A comprehensive set of mathematical functions.

```APIDOC
## ease.InBack

### Description
Applies an ease-in-back transition.

### Method
Unknown

### Endpoint
Unknown

## ease.InBounce

### Description
Applies an ease-in-bounce transition.

### Method
Unknown

### Endpoint
Unknown

## ease.InCirc

### Description
Applies an ease-in-circular transition.

### Method
Unknown

### Endpoint
Unknown

## ease.InCubic

### Description
Applies an ease-in-cubic transition.

### Method
Unknown

### Endpoint
Unknown

## ease.InElastic

### Description
Applies an ease-in-elastic transition.

### Method
Unknown

### Endpoint
Unknown

## ease.InExpo

### Description
Applies an ease-in-exponential transition.

### Method
Unknown

### Endpoint
Unknown

## ease.InOutBack

### Description
Applies an ease-in-out-back transition.

### Method
Unknown

### Endpoint
Unknown

## ease.InOutBounce

### Description
Applies an ease-in-out-bounce transition.

### Method
Unknown

### Endpoint
Unknown

## ease.InOutCirc

### Description
Applies an ease-in-out-circular transition.

### Method
Unknown

### Endpoint
Unknown

## ease.InOutCubic

### Description
Applies an ease-in-out-cubic transition.

### Method
Unknown

### Endpoint
Unknown

## ease.InOutElastic

### Description
Applies an ease-in-out-elastic transition.

### Method
Unknown

### Endpoint
Unknown

## ease.InOutExpo

### Description
Applies an ease-in-out-exponential transition.

### Method
Unknown

### Endpoint
Unknown

## ease.InOutQuad

### Description
Applies an ease-in-out-quadratic transition.

### Method
Unknown

### Endpoint
Unknown

## ease.InOutQuart

### Description
Applies an ease-in-out-quartic transition.

### Method
Unknown

### Endpoint
Unknown

## ease.InOutQuint

### Description
Applies an ease-in-out-quintic transition.

### Method
Unknown

### Endpoint
Unknown

## ease.InOutSine

### Description
Applies an ease-in-out-sinusoidal transition.

### Method
Unknown

### Endpoint
Unknown

## ease.InQuad

### Description
Applies an ease-in-quadratic transition.

### Method
Unknown

### Endpoint
Unknown

## ease.InQuart

### Description
Applies an ease-in-quartic transition.

### Method
Unknown

### Endpoint
Unknown

## ease.InQuint

### Description
Applies an ease-in-quintic transition.

### Method
Unknown

### Endpoint
Unknown

## ease.InSine

### Description
Applies an ease-in-sinusoidal transition.

### Method
Unknown

### Endpoint
Unknown

## ease.OutBack

### Description
Applies an ease-out-back transition.

### Method
Unknown

### Endpoint
Unknown

## ease.OutBounce

### Description
Applies an ease-out-bounce transition.

### Method
Unknown

### Endpoint
Unknown

## ease.OutCirc

### Description
Applies an ease-out-circular transition.

### Method
Unknown

### Endpoint
Unknown

## ease.OutCubic

### Description
Applies an ease-out-cubic transition.

### Method
Unknown

### Endpoint
Unknown

## ease.OutElastic

### Description
Applies an ease-out-elastic transition.

### Method
Unknown

### Endpoint
Unknown

## ease.OutExpo

### Description
Applies an ease-out-exponential transition.

### Method
Unknown

### Endpoint
Unknown

## ease.OutQuad

### Description
Applies an ease-out-quadratic transition.

### Method
Unknown

### Endpoint
Unknown

## ease.OutQuart

### Description
Applies an ease-out-quartic transition.

### Method
Unknown

### Endpoint
Unknown

## ease.OutQuint

### Description
Applies an ease-out-quintic transition.

### Method
Unknown

### Endpoint
Unknown

## ease.OutSine

### Description
Applies an ease-out-sinusoidal transition.

### Method
Unknown

### Endpoint
Unknown

## huge

### Description
Returns a very large number.

### Method
Unknown

### Endpoint
Unknown

## pi

### Description
Returns the value of Pi.

### Method
Unknown

### Endpoint
Unknown

## tau

### Description
Returns the value of Tau.

### Method
Unknown

### Endpoint
Unknown

## abs

### Description
Returns the absolute value of a number.

### Method
Unknown

### Endpoint
Unknown

## acos

### Description
Returns the arc cosine of a number.

### Method
Unknown

### Endpoint
Unknown

## AngleDifference

### Description
Calculates the difference between two angles.

### Method
Unknown

### Endpoint
Unknown

## Approach

### Description
Approaches a target value.

### Method
Unknown

### Endpoint
Unknown

## ApproachAngle

### Description
Approaches a target angle.

### Method
Unknown

### Endpoint
Unknown

## asin

### Description
Returns the arc sine of a number.

### Method
Unknown

### Endpoint
Unknown

## atan

### Description
Returns the arc tangent of a number.

### Method
Unknown

### Endpoint
Unknown

## atan2

### Description
Returns the arc tangent of the quotient of its arguments.

### Method
Unknown

### Endpoint
Unknown

## BinToInt

### Description
Converts a binary string to an integer.

### Method
Unknown

### Endpoint
Unknown

## BSSplinePoint

### Description
Calculates a point on a Bezier spline.

### Method
Unknown

### Endpoint
Unknown

## calcBSplineN

### Description
Calculates a point on a B-spline curve.

### Method
Unknown

### Endpoint
Unknown

## ceil

### Description
Returns the smallest integer greater than or equal to a number.

### Method
Unknown

### Endpoint
Unknown

## CHSpline

### Description
Represents a Catmull-Rom spline.

### Method
Unknown

### Endpoint
Unknown

## Clamp

### Description
Clamps a value within a specified range.

### Method
Unknown

### Endpoint
Unknown

## cos

### Description
Returns the cosine of an angle.

### Method
Unknown

### Endpoint
Unknown

## cosh

### Description
Returns the hyperbolic cosine of a number.

### Method
Unknown

### Endpoint
Unknown

## CubicBezier

### Description
Calculates a point on a cubic Bezier curve.

### Method
Unknown

### Endpoint
Unknown

## deg

### Description
Converts radians to degrees.

### Method
Unknown

### Endpoint
Unknown

## Dist

### Description
Calculates the distance between two points.

### Method
Unknown

### Endpoint
Unknown

## Distance

### Description
Calculates the distance between two points (alternative).

### Method
Unknown

### Endpoint
Unknown

## DistanceSqr

### Description
Calculates the squared distance between two points.

### Method
Unknown

### Endpoint
Unknown

## EaseInOut

### Description
Applies a generic ease-in-out transition.

### Method
Unknown

### Endpoint
Unknown

## exp

### Description
Returns e raised to the power of a number.

### Method
Unknown

### Endpoint
Unknown

## Factorial

### Description
Calculates the factorial of a number.

### Method
Unknown

### Endpoint
Unknown

## floor

### Description
Returns the largest integer less than or equal to a number.

### Method
Unknown

### Endpoint
Unknown

## fmod

### Description
Returns the floating-point remainder of a division.

### Method
Unknown

### Endpoint
Unknown

## frexp

### Description
Decomposes a floating-point number into its mantissa and exponent.

### Method
Unknown

### Endpoint
Unknown

## IntToBin

### Description
Converts an integer to a binary string.

### Method
Unknown

### Endpoint
Unknown

## IsNearlyEqual

### Description
Checks if two numbers are nearly equal.

### Method
Unknown

### Endpoint
Unknown

## ldexp

### Description
Multiplies a floating-point number by a power of 2.

### Method
Unknown

### Endpoint
Unknown

## log

### Description
Returns the natural logarithm of a number.

### Method
Unknown

### Endpoint
Unknown

## log10

```

--------------------------------

### Menu and Menubar Functions in Garry's Mod

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517283

Functions for recording menu frames and initializing menubar elements.

```Lua
RecordFrame()
Init()
IsParent()
ParentTo()
```

--------------------------------

### Control Progress Bars with DProgress

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519166

Functions for setting and getting the progress fraction of a progress bar element.

```Lua
DProgress:GetFraction()
DProgress:SetFraction(fraction)
```

--------------------------------

### Garry's Mod API: Debugging and Information Retrieval

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A554509

Offers a suite of functions for debugging code and retrieving information about the game environment, including function call stacks, variable scopes, and hook management.

```lua
debug.getfenv(object)
debug.getinfo(functionOrNumber, what)
debug.getlocal(stackLevel, localIndex)
debug.getupvalue(func, upIndex)
debug.setfenv(object, environment)
debug.sethook(hook, mask, count)
debug.setupvalue(func, upIndex, value)
debug.traceback(err, level)
debug.getregistry()
```

--------------------------------

### Control Size to Contents with DSizeToContents

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

Functions for setting and getting the X and Y dimensions of an element based on its content.

```Lua
DSizeToContents:GetSizeX()
DSizeToContents:GetSizeY()
DSizeToContents:SetSizeX(size)
DSizeToContents:SetSizeY(size)
```

--------------------------------

### Get Decimals for Float Property with DProperty_Float

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

Retrieves the number of decimal places for a float property input.

```Lua
DProperty_Float:GetDecimals()
```

--------------------------------

### Garry's Mod API: Debugging and Information Retrieval

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A552474

Offers a suite of functions for debugging code and retrieving information about the game environment, including function call stacks, variable scopes, and hook management.

```lua
debug.getfenv(object)
debug.getinfo(functionOrNumber, what)
debug.getlocal(stackLevel, localIndex)
debug.getupvalue(func, upIndex)
debug.setfenv(object, environment)
debug.sethook(hook, mask, count)
debug.setupvalue(func, upIndex, value)
debug.traceback(err, level)
debug.getregistry()
```

--------------------------------

### Control Progress Bars with DProgress

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

Functions for setting and getting the progress fraction of a progress bar element.

```Lua
DProgress:GetFraction()
DProgress:SetFraction(fraction)
```

--------------------------------

### FileBrowser Setup with SetupFiles

Source: https://wiki.facepunch.com/gmod/~diff%3A527707

SetupFiles is responsible for populating the DFileBrowser with the files from the current directory.

```Lua
-- Populate the file browser with files
fileBrowser:SetupFiles()
```

--------------------------------

### Control Size to Contents with DSizeToContents

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517283

Functions for setting and getting the X and Y dimensions of an element based on its content.

```Lua
DSizeToContents:GetSizeX()
DSizeToContents:GetSizeY()
DSizeToContents:SetSizeX(size)
DSizeToContents:SetSizeY(size)
```

--------------------------------

### Video Recording - Garry's Mod Lua

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A513972

Function to start video recording within Garry's Mod.

```lua
-- Record(enable)
```

--------------------------------

### Menu and Menubar Functions in Garry's Mod

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519166

Functions for recording menu frames and initializing menubar elements.

```Lua
RecordFrame()
Init()
IsParent()
ParentTo()
```

--------------------------------

### Get Decimals for Float Property with DProperty_Float

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517283

Retrieves the number of decimal places for a float property input.

```Lua
DProperty_Float:GetDecimals()
```

--------------------------------

### NPC Arrival Sequence

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519166

Sets and retrieves the animation sequence the NPC should play upon arrival at its destination.

```Lua
SetArrivalSequence( npc, sequenceName )
GetArrivalSequence( npc )
```

--------------------------------

### Control Progress Bars with DProgress

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517283

Functions for setting and getting the progress fraction of a progress bar element.

```Lua
DProgress:GetFraction()
DProgress:SetFraction(fraction)
```

--------------------------------

### Start API

Source: https://wiki.facepunch.com/gmod/GM%3APreDrawSkyBox~history

Initiates a process or action.

```APIDOC
## Start API

Initiates a process or action.

### Function

- **Start**: Starts a process.
```

--------------------------------

### Get Decimals for Float Property with DProperty_Float

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A513972

Retrieves the number of decimal places for a float property input.

```Lua
DProperty_Float:GetDecimals()
```

--------------------------------

### Control Progress Bars with DProgress

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A513972

Functions for setting and getting the progress fraction of a progress bar element.

```Lua
DProgress:GetFraction()
DProgress:SetFraction(fraction)
```

--------------------------------

### GMod Lua: Get Loudest Sound Hint

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Finds the position and name of the loudest sound currently playing within a given radius.

```lua
sound.GetLoudestSoundHint( pos, radius )
```

--------------------------------

### Player Management API

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517162

Functions for retrieving and managing player information, including bots and human players.

```APIDOC
## Player Management API

### Description
Provides comprehensive functions for accessing and managing player data, including creating bots, retrieving players by various identifiers, and iterating through connected players.

### Functions
- `player.CreateNextBot()`
- `player.GetAll()`
- `player.GetBots()`
- `player.GetByAccountID()`
- `player.GetByID()`
- `player.GetBySteamID()`
- `player.GetBySteamID64()`
- `player.GetByUniqueID()`
- `player.GetCount()`
- `player.GetCountConnecting()`
- `player.GetHumans()`
- `player.Iterator()`
```

--------------------------------

### List Manipulation Functions in Garry's Mod

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Functions for creating and manipulating lists, including adding, getting, removing, and checking for entries.

```Lua
Add()
Contains()
Get()
GetEntry()
GetForEdit()
GetTable()
HasEntry()
RemoveEntry()
Set()
```

--------------------------------

### Garry's Mod API: Debugging and Information Retrieval

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A526509

Offers a suite of functions for debugging code and retrieving information about the game environment, including function call stacks, variable scopes, and hook management.

```lua
debug.getfenv(object)
debug.getinfo(functionOrNumber, what)
debug.getlocal(stackLevel, localIndex)
debug.getupvalue(func, upIndex)
debug.setfenv(object, environment)
debug.sethook(hook, mask, count)
debug.setupvalue(func, upIndex, value)
debug.traceback(err, level)
debug.getregistry()
```

--------------------------------

### Notification Module

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A552474

Functions for managing notifications.

```APIDOC
## notification.AddLegacy

### Description
Adds a legacy notification.

### Method
N/A

### Endpoint
N/A

## notification.AddProgress

### Description
Adds a progress notification.

### Method
N/A

### Endpoint
N/A

## notification.Kill

### Description
Kills a notification.

### Method
N/A

### Endpoint
N/A
```

--------------------------------

### Garry's Mod Sound Playback

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A561175

Functions for playing sounds, emitting sentences, and getting sound durations in Garry's Mod.

```Lua
CreateSound( entity, filename )
EmitSentence( sentence, origin, volume, soundLevel, pitch, delay )
EmitSound( filename, origin, volume, soundLevel, pitch, delay )
Sound( filename )
SoundDuration( filename )
```

--------------------------------

### GMod Entity: GetAttachment

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Gets the world-space transform of a specific attachment point on the entity's model. Used for attaching props or effects.

```Lua
Entity:GetAttachment(attachmentID)
```

--------------------------------

### GMod Lua: Get Search Results

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A552474

Retrieves search results from registered providers based on a query string.

```lua
search.GetResults( query )
```

--------------------------------

### Control Size to Contents with DSizeToContents

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A561175

Functions for setting and getting the X and Y dimensions of an element based on its content.

```Lua
DSizeToContents:GetSizeX()
DSizeToContents:GetSizeY()
DSizeToContents:SetSizeX(size)
DSizeToContents:SetSizeY(size)
```

--------------------------------

### Package Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

Functions related to Lua package management, allowing inspection of loaded modules.

```lua
loaded
seeall
```

--------------------------------

### Get Decimals for Float Property with DProperty_Float

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A561175

Retrieves the number of decimal places for a float property input.

```Lua
DProperty_Float:GetDecimals()
```

--------------------------------

### Garry's Mod C++ Module Setup

Source: https://wiki.facepunch.com/gmod/Entity%3AGetRight~history

Instructions for setting up Visual Studio for C++ binary module development.

```cpp
Setting Visual Studio Up for Making Binary Modules
```

--------------------------------

### Start Function

Source: https://wiki.facepunch.com/gmod/WEAPON%3ADrawHUDBackground~history

Initiates the process or system.

```APIDOC
## Start Function

### Description
Initiates the process or system.

### POST /Start
Starts the process.
```

--------------------------------

### Control Progress Bars with DProgress

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A561175

Functions for setting and getting the progress fraction of a progress bar element.

```Lua
DProgress:GetFraction()
DProgress:SetFraction(fraction)
```

--------------------------------

### GMod Entity: GetCollisionBounds

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A561175

Gets the collision bounding box of the entity. Returns a min and max vector.

```Lua

```

--------------------------------

### GMod Entity: GetChildren

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A561175

Gets a list of all child entities of the current entity. Returns a table of entities.

```Lua
Entity:GetChildren()
```

--------------------------------

### DListView Methods

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A526509

Comprehensive methods for DListViews, covering column management, line manipulation, sorting, and selection.

```Lua
DListView:DoDoubleClick()
DListView:OnRowRightClick()
DListView:OnRowSelected()
DListView:AddColumn()
DListView:AddLine()
DListView:ClearSelection()
DListView:ColumnWidth()
DListView:DataLayout()
DListView:DisableScrollbar()
DListView:FixColumnsLayout()
DListView:GetCanvas()
DListView:GetDataHeight()
DListView:GetDirty()
DListView:GetHeaderHeight()
DListView:GetHideHeaders()
DListView:GetInnerTall()
DListView:GetLine()
DListView:GetLines()
DListView:GetMultiSelect()
DListView:GetSelected()
DListView:GetSelectedLine()
DListView:GetSortable()
DListView:GetSortedID()
DListView:OnClickLine()
DListView:OnRequestResize()
DListView:RemoveLine()
DListView:SelectFirstItem()
DListView:SelectItem()
DListView:SetDataHeight()
DListView:SetDirty()
DListView:SetHeaderHeight()
DListView:SetHideHeaders()
DListView:SetMultiSelect()
DListView:SetSortable()
DListView:SortByColumn()
DListView:SortByColumns()
```

--------------------------------

### GMod Entity: GetBrushSurfaces

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A561175

Gets all brush surfaces of the entity. Returns a table of brush surface data.

```Lua
Entity:GetBrushSurfaces()
```

--------------------------------

### GMod Entity: GetBoneSurfaceProp

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A561175

Gets the surface property of a specific bone. Used for physics material interactions.

```Lua
Entity:GetBoneSurfaceProp(boneName)
```

--------------------------------

### GMod Entity: GetBoneCount

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A561175

Gets the total number of bones in the entity's skeleton. Returns an integer.

```Lua
Entity:GetBoneCount()
```

--------------------------------

### GMod Lua: Get Search Results

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517162

Retrieves search results from registered providers based on a query string.

```lua
search.GetResults( query )
```

--------------------------------

### GMod Entity: GetAnimTime

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A561175

Gets the current playback time of the entity's animation. Returns a float.

```Lua
Entity:GetAnimTime()
```

--------------------------------

### Garry's Mod API: Engine Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519166

Interacts with the Garry's Mod engine, managing game modes, addons, demos, and video settings. It also provides access to frame timing and server information.

```lua
engine.AbsoluteFrameTime()
engine.ServerFrameTime()
engine.TickCount()
engine.TickInterval()
engine.GetAddons()
engine.GetGamemodes()
engine.GetGames()
engine.GetUserContent()
engine.IsPlayingDemo()
engine.IsRecordingDemo()
engine.GetDemoPlaybackStartTick()
engine.GetDemoPlaybackTick()
engine.GetDemoPlaybackTimeScale()
engine.GetDemoPlaybackTotalTicks()
engine.OpenDupe(filename)
engine.WriteDupe(filename, data)
engine.WriteSave(filename, data)
engine.SetMounted(addonName, mounted)
engine.ActiveGamemode()
engine.CloseServer()
engine.LightStyle(index, style)
engine.VideoSettings(settings)
```

--------------------------------

### HTTP Functions

Source: https://wiki.facepunch.com/gmod/Tool%3AStartGhostEntity~edit

Functions for making HTTP requests.

```APIDOC
## Fetch

### Description
Fetches data from a URL.

### Method
Unknown

### Endpoint
Unknown

## Post

### Description
Sends data to a URL using the POST method.

### Method
Unknown

### Endpoint
Unknown
```

--------------------------------

### GMod Entity: GetAnimCount

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A561175

Gets the number of animations available for the entity's model. Returns an integer.

```Lua
Entity:GetAnimCount()
```

--------------------------------

### GMod Entity: EyePos

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A561175

Gets the current eye position of the entity. Useful for AI or player-controlled entities.

```Lua
Entity:EyePos()
```

--------------------------------

### Package Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517283

Functions related to Lua package management, allowing inspection of loaded modules.

```lua
loaded
seeall
```

--------------------------------

### GMod Entity: EyeAngles

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A561175

Gets the current eye angles of the entity. Useful for AI or player-controlled entities.

```Lua
Entity:EyeAngles()
```

--------------------------------

### Menu and Menubar Functions in Garry's Mod

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517161

Functions for recording menu frames and initializing menubar elements.

```Lua
RecordFrame()
Init()
IsParent()
ParentTo()
```

--------------------------------

### Control Size to Contents with DSizeToContents

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A554509

Functions for setting and getting the X and Y dimensions of an element based on its content.

```Lua
DSizeToContents:GetSizeX()
DSizeToContents:GetSizeY()
DSizeToContents:SetSizeX(size)
DSizeToContents:SetSizeY(size)
```

--------------------------------

### Garry's Mod API: Engine Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517283

Interacts with the Garry's Mod engine, managing game modes, addons, demos, and video settings. It also provides access to frame timing and server information.

```lua
engine.AbsoluteFrameTime()
engine.ServerFrameTime()
engine.TickCount()
engine.TickInterval()
engine.GetAddons()
engine.GetGamemodes()
engine.GetGames()
engine.GetUserContent()
engine.IsPlayingDemo()
engine.IsRecordingDemo()
engine.GetDemoPlaybackStartTick()
engine.GetDemoPlaybackTick()
engine.GetDemoPlaybackTimeScale()
engine.GetDemoPlaybackTotalTicks()
engine.OpenDupe(filename)
engine.WriteDupe(filename, data)
engine.WriteSave(filename, data)
engine.SetMounted(addonName, mounted)
engine.ActiveGamemode()
engine.CloseServer()
engine.LightStyle(index, style)
engine.VideoSettings(settings)
```

--------------------------------

### GMod Documentation Categories

Source: https://wiki.facepunch.com/gmod/GM%3AInitialize~edit

A categorized list of documentation topics for GMod, covering various aspects of the game's development and functionality.

```lua
2D Rendering Functions
2D Rendering Hooks
3D Rendering Functions
3D Rendering Hooks
Base HUD Element List
Blocked ConCommands
Common Sounds
Common Weapon Models
CS:S Kill Icons
Cursors
Default Ammo Types
Default Effects
Default Fonts
Default Lists
Default Palette
DSP Presets
Entity Callbacks
File Search Paths
Flag Icon List
Global States
Gradients
Half-Life 2 Sounds List
Hint Class List
Lua Hooks Order
Material Flags
Post-Processing Materials
Render Hook Order
Shaders
Silkicons
VGUI and Derma Elements List
```

--------------------------------

### Get Decimals for Float Property with DProperty_Float

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A554509

Retrieves the number of decimal places for a float property input.

```Lua
DProperty_Float:GetDecimals()
```

--------------------------------

### Control Progress Bars with DProgress

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A554509

Functions for setting and getting the progress fraction of a progress bar element.

```Lua
DProgress:GetFraction()
DProgress:SetFraction(fraction)
```

--------------------------------

### Setup DFileBrowser

Source: https://wiki.facepunch.com/gmod/Player%3ASetViewEntity~history

Initializes and sets up the DFileBrowser, potentially loading the initial directory and file list. This function is called after the browser is created.

```lua
function DFileBrowser:Setup( path, filter ) end
```

--------------------------------

### Control Size to Contents with DSizeToContents

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A554509

Functions for setting and getting the X and Y dimensions of an element based on its content.

```Lua
DSizeToContents:GetSizeX()
DSizeToContents:GetSizeY()
DSizeToContents:SetSizeX(size)
DSizeToContents:SetSizeY(size)
```

--------------------------------

### Package Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A513972

Functions related to Lua package management, allowing inspection of loaded modules.

```lua
loaded
seeall
```

--------------------------------

### Get Decimals for Float Property with DProperty_Float

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A554509

Retrieves the number of decimal places for a float property input.

```Lua
DProperty_Float:GetDecimals()
```

--------------------------------

### Control Progress Bars with DProgress

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A554509

Functions for setting and getting the progress fraction of a progress bar element.

```Lua
DProgress:GetFraction()
DProgress:SetFraction(fraction)
```

--------------------------------

### Setting Up Visual Studio for Binary Modules

Source: https://wiki.facepunch.com/gmod/2D_Rendering_Functions~diff%3A544185

A guide to configuring Visual Studio for the development of binary modules for Garry's Mod, including project setup and build configurations.

```c
// Visual Studio project settings for C++ binary modules would be detailed.
```

--------------------------------

### GMod Lua: Get Sound Table

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A554509

Returns the internal table containing all registered sounds and their properties.

```lua
sound.GetTable()
```

--------------------------------

### Presets API

Source: https://wiki.facepunch.com/gmod/Player%3ASetupHands~edit

Manages presets, including adding, removing, and renaming.

```APIDOC
## Presets API

### Description
API for managing presets, allowing creation, deletion, renaming, and checking for existence.

### Endpoints

- `presets.Add(name, data)
- `presets.BadNameAlert(name)
- `presets.Exists(name)
- `presets.GetTable(name)
- `presets.OverwritePresetPrompt(name)
- `presets.Remove(name)
- `presets.Rename(oldName, newName)

### Parameters

#### Path Parameters

(No path parameters are defined for these endpoints in the provided text.)

#### Query Parameters

- `name` (string) - The name of the preset.
- `data` (table) - The data for the preset.
- `oldName` (string) - The current name of the preset.
- `newName` (string) - The new name for the preset.

#### Request Body

(No request bodies are defined for these endpoints in the provided text.)

### Request Example

(No request examples are provided in the provided text.)

### Response

#### Success Response (200)

- `result` (any) - The result of the preset operation.
```

--------------------------------

### GMod Lua: Get Scripted Entity Spawnable Status

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A554509

Checks if a scripted entity can be spawned in the game.

```lua
scripted_ents.GetSpawnable( className )
```

--------------------------------

### Garry's Mod API: Debugging and Information Retrieval

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A561175

Offers a suite of functions for debugging code and retrieving information about the game environment, including function call stacks, variable scopes, and hook management.

```lua
debug.getfenv(object)
debug.getinfo(functionOrNumber, what)
debug.getlocal(stackLevel, localIndex)
debug.getupvalue(func, upIndex)
debug.setfenv(object, environment)
debug.sethook(hook, mask, count)
debug.setupvalue(func, upIndex, value)
debug.traceback(err, level)
debug.getregistry()
```

--------------------------------

### GMod Lua: Get List of Scripted Entities

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A554509

Returns a list of all registered scripted entity names.

```lua
scripted_ents.GetList()
```

--------------------------------

### GMod Entity: GetCollisionBounds

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A554509

Gets the collision bounding box of the entity. Returns a min and max vector.

```Lua

```

--------------------------------

### Lua 'Hello World' Script

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519492

A basic Lua script to print 'Hello World' to the Garry's Mod console. This demonstrates the fundamental `print` function and its usage with string arguments.

```lua
print( "Hello world" )
```

--------------------------------

### GMod Lua: Query Server List

Source: https://wiki.facepunch.com/gmod/GM%3ASetupMove~edit

Initiates a query to find available game servers based on specified criteria.

```lua
serverlist.Query( filter, callback )
```

--------------------------------

### GMod Entity: GetChildren

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A554509

Gets a list of all child entities of the current entity. Returns a table of entities.

```Lua
Entity:GetChildren()
```

--------------------------------

### Language Module

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

Functions for language-specific operations.

```APIDOC
## Language Module

### Description
Functions for language-specific operations.

### Endpoints
- `language.Add(phrase, text)`
- `language.GetPhrase(phrase)`
```

--------------------------------

### Garry's Mod UI Elements

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

Functions for creating and managing UI elements like labels and context menus in Garry's Mod.

```Lua
Label( text, parent )
CreateContextMenu( panel )
```

--------------------------------

### GMod Entity: GetBrushSurfaces

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A554509

Gets all brush surfaces of the entity. Returns a table of brush surface data.

```Lua
Entity:GetBrushSurfaces()
```

--------------------------------

### GMod Entity: GetBoneSurfaceProp

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A554509

Gets the surface property of a specific bone. Used for physics material interactions.

```Lua
Entity:GetBoneSurfaceProp(boneName)
```

--------------------------------

### Garry's Mod API: Debugging and Information Retrieval

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517162

Offers a suite of functions for debugging code and retrieving information about the game environment, including function call stacks, variable scopes, and hook management.

```lua
debug.getfenv(object)
debug.getinfo(functionOrNumber, what)
debug.getlocal(stackLevel, localIndex)
debug.getupvalue(func, upIndex)
debug.setfenv(object, environment)
debug.sethook(hook, mask, count)
debug.setupvalue(func, upIndex, value)
debug.traceback(err, level)
debug.getregistry()
```

--------------------------------

### Workshop File Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Utilities for interacting with Garry's Mod Workshop files, including fetching subscribed items, publishing content, and retrieving user information.

```Lua
-- Example: Fetching subscribed workshop items
WorkshopFileBase.FetchSubscribed()

-- Example: Publishing a workshop file (requires more context and parameters)
-- WorkshopFileBase.Publish(filePath, title, description, tags)
```

--------------------------------

### GMod Entity: GetBoneCount

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A554509

Gets the total number of bones in the entity's skeleton. Returns an integer.

```Lua
Entity:GetBoneCount()
```

--------------------------------

### GMod Entity: GetAnimTime

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A554509

Gets the current playback time of the entity's animation. Returns a float.

```Lua
Entity:GetAnimTime()
```

--------------------------------

### Notification Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Functions for managing in-game notifications.

```APIDOC
## Notification Functions

### Description
Allows for the management of in-game notifications, including adding legacy notifications, adding progress notifications, and killing existing notifications.

### Methods
- AddLegacy
- AddProgress
- Kill
```

--------------------------------

### GMod Entity: GetAnimCount

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A554509

Gets the number of animations available for the entity's model. Returns an integer.

```Lua
Entity:GetAnimCount()
```

--------------------------------

### Garry's Mod UI Panel and Input Handling

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A554509

Functions for creating and managing UI panels, handling input events, and displaying tooltips in Garry's Mod.

```Lua
CreateContextMenu( panel )
FindTooltip( panel )
Label( text, parent )
RegisterDermaMenuForClose( panel )
RemoveTooltip( panel )
SetClipboardText( text )
StartTooltip( panel, text )

```

--------------------------------

### GMod Entity: EyePos

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A554509

Gets the current eye position of the entity. Useful for AI or player-controlled entities.

```Lua
Entity:EyePos()
```

--------------------------------

### Garry's Mod UI Elements

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A513972

Functions for creating and managing UI elements like labels and context menus in Garry's Mod.

```Lua
Label( text, parent )
CreateContextMenu( panel )
```

--------------------------------

### GMod Entity: EyeAngles

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A554509

Gets the current eye angles of the entity. Useful for AI or player-controlled entities.

```Lua
Entity:EyeAngles()
```

--------------------------------

### GMod Lua: Get Search Results

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A526509

Retrieves search results from registered providers based on a query string.

```lua
search.GetResults( query )
```

--------------------------------

### Garry's Mod Lua: Creating Binary Modules: Rust

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A561175

Explains how to create binary modules for Garry's Mod using the Rust programming language. This involves setting up Rust and integrating it with the Garry's Mod module system.

```Rust
// Example of a Rust function that could be exposed to Lua
#[no_mangle]
pub extern "C" fn add_numbers(a: ffi::GarrysMod::ILuaShared, b: ffi::GarrysMod::ILuaShared) -> ffi::GarrysMod::GarrysMod_PushTypes::Number {
    let num_a = a.CheckNumber(-1);
    let num_b = b.CheckNumber(-2);
    a.PushNumber(num_a + num_b);
    1
}
```

--------------------------------

### Control Size to Contents with DSizeToContents

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A552474

Functions for setting and getting the X and Y dimensions of an element based on its content.

```Lua
DSizeToContents:GetSizeX()
DSizeToContents:GetSizeY()
DSizeToContents:SetSizeX(size)
DSizeToContents:SetSizeY(size)
```

--------------------------------

### NPC Activity and Sequence Control

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519166

Functions to set, get, and manage NPC activities and sequences, which define animations and actions performed by the NPC.

```Lua
SetActivity( npc, activityName )
GetActivity( npc )
PlaySequenceAndWait( npc, sequenceName, activityName )
```

--------------------------------

### Get Decimals for Float Property with DProperty_Float

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A552474

Retrieves the number of decimal places for a float property input.

```Lua
DProperty_Float:GetDecimals()
```

--------------------------------

### UI Element Initialization and Setup

Source: https://wiki.facepunch.com/gmod/Player%3AIsTyping~edit

Functions for initializing and setting up UI elements, such as building controls for a color combo box or setting material properties for buttons.

```lua
function DColorCombo:BuildControls() end
function DButton:SetMaterial(material) end
```

--------------------------------

### GMod Categories: Rendering and Visuals

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A529240

Categorized lists related to rendering, including 2D and 3D functions and hooks, materials, and shaders.

```lua
2D Rendering Functions
2D Rendering Hooks
3D Rendering Functions
3D Rendering Hooks
Material Flags
Post-Processing Materials
Render Hook Order
Shaders
```

--------------------------------

### Control Progress Bars with DProgress

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A552474

Functions for setting and getting the progress fraction of a progress bar element.

```Lua
DProgress:GetFraction()
DProgress:SetFraction(fraction)
```

--------------------------------

### GMod Lua: Get Sound Table

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A552474

Returns the internal table containing all registered sounds and their properties.

```lua
sound.GetTable()
```

--------------------------------

### Client Begin Connect Event

Source: https://wiki.facepunch.com/gmod/Setting_Visual_Studio_Up_for_Making_Binary_Modules~edit

Fired on the server when a client begins the connection process.

```lua
client_beginconnect

```

--------------------------------

### GMod Lua: Get Scripted Entity Spawnable Status

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A552474

Checks if a scripted entity can be spawned in the game.

```lua
scripted_ents.GetSpawnable( className )
```

--------------------------------

### Weapon Initialization and Data Setup

Source: https://wiki.facepunch.com/gmod/Structures/TeamData~history

Handles the initial setup of a weapon and the configuration of its data tables.

```lua
Initialize
SetupDataTables
```

--------------------------------

### GMod Lua: Get List of Scripted Entities

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A552474

Returns a list of all registered scripted entity names.

```lua
scripted_ents.GetList()
```

--------------------------------

### Garry's Mod Sound Playback

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519490

Functions for playing sounds, emitting sentences, and getting sound durations in Garry's Mod.

```Lua
CreateSound( entity, filename )
EmitSentence( sentence, origin, volume, soundLevel, pitch, delay )
EmitSound( filename, origin, volume, soundLevel, pitch, delay )
Sound( filename )
SoundDuration( filename )
```

--------------------------------

### GMod Constants: Sound and Audio

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519490

Constants for sound properties, levels, and types.

```lua
SND
SNDLVL
SOUND
STEPSOUNDTIME
```

--------------------------------

### UI Preset and Configuration Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519490

Functions for managing presets, saving configurations, and adding options to UI elements like toolbars or property editors.

```Lua
ControlPresets.AddConVar
ControlPresets.AddOption
ControlPresets.Clear
ControlPresets.GetConVars
ControlPresets.OnSelect
ControlPresets.QuickSaveInternal
ControlPresets.QuickSavePreset
ControlPresets.ReloadPresets
ControlPresets.SetLabel
ControlPresets.SetOptions
ControlPresets.SetPreset
ControlPresets.Update
```

--------------------------------

### GMod Entity: GetCollisionBounds

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A552474

Gets the collision bounding box of the entity. Returns a min and max vector.

```Lua

```

--------------------------------

### GMod Entity: GetChildren

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A552474

Gets a list of all child entities of the current entity. Returns a table of entities.

```Lua
Entity:GetChildren()
```

--------------------------------

### Setup DFileBrowser

Source: https://wiki.facepunch.com/gmod/Shaders/g_refract~history

Initializes and configures the DFileBrowser, including setting base folders, file types, and other display options.

```lua
-- Example usage:
-- fileBrowser:Setup( baseFolder, fileTypes )
```

--------------------------------

### GMod Entity: GetBrushSurfaces

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A552474

Gets all brush surfaces of the entity. Returns a table of brush surface data.

```Lua
Entity:GetBrushSurfaces()
```

--------------------------------

### GMod Documentation Categories

Source: https://wiki.facepunch.com/gmod/GM%3AInitialize~edit

A categorized list of documentation topics for GMod, covering various aspects of the game's development and functionality.

```lua
2D Rendering Functions
2D Rendering Hooks
3D Rendering Functions
3D Rendering Hooks
Base HUD Element List
Blocked ConCommands
Common Sounds
Common Weapon Models
CS:S Kill Icons
Cursors
Default Ammo Types
Default Effects
Default Fonts
Default Lists
Default Palette
DSP Presets
Entity Callbacks
File Search Paths
Flag Icon List
Global States
Gradients
Half-Life 2 Sounds List
Hint Class List
Lua Hooks Order
Material Flags
Post-Processing Materials
Render Hook Order
Shaders
Silkicons
VGUI and Derma Elements List
```

--------------------------------

### GMod Entity: GetBoneSurfaceProp

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A552474

Gets the surface property of a specific bone. Used for physics material interactions.

```Lua
Entity:GetBoneSurfaceProp(boneName)
```

--------------------------------

### Package Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Variables~diff%3A517580

Functions for managing loaded packages and viewing all available packages.

```APIDOC
## Package Functions

### Description
These functions provide insights into the game's package management system. You can check if a package is loaded or view a list of all available packages.

### Methods
- loaded
- seeall
```

--------------------------------

### Player API

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A528523

Functions for managing and retrieving player information.

```APIDOC
## Player API

### Description
Provides functions to interact with players in the game, including creating bots, retrieving player lists, and accessing player data by various identifiers.

### Endpoints
- **player.CreateNextBot**: Creates a new AI bot.
- **player.GetAll**: Retrieves a list of all connected players.
- **player.GetBots**: Retrieves a list of all connected AI bots.
- **player.GetByAccountID**: Gets a player by their account ID.
- **player.GetByID**: Gets a player by their internal ID.
- **player.GetBySteamID**: Gets a player by their SteamID.
- **player.GetBySteamID64**: Gets a player by their 64-bit SteamID.
- **player.GetByUniqueID**: Gets a player by their unique ID.
- **player.GetCount**: Gets the total number of connected players.
- **player.GetCountConnecting**: Gets the number of players currently connecting.
- **player.GetHumans**: Retrieves a list of all human (non-bot) players.
- **player.Iterator**: Returns an iterator for players.
```

--------------------------------

### GMod Entity: GetBoneCount

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A552474

Gets the total number of bones in the entity's skeleton. Returns an integer.

```Lua
Entity:GetBoneCount()
```

--------------------------------

### Garry's Mod API: Engine Functions

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517161

Interacts with the Garry's Mod engine, managing game modes, addons, demos, and video settings. It also provides access to frame timing and server information.

```lua
engine.AbsoluteFrameTime()
engine.ServerFrameTime()
engine.TickCount()
engine.TickInterval()
engine.GetAddons()
engine.GetGamemodes()
engine.GetGames()
engine.GetUserContent()
engine.IsPlayingDemo()
engine.IsRecordingDemo()
engine.GetDemoPlaybackStartTick()
engine.GetDemoPlaybackTick()
engine.GetDemoPlaybackTimeScale()
engine.GetDemoPlaybackTotalTicks()
engine.OpenDupe(filename)
engine.WriteDupe(filename, data)
engine.WriteSave(filename, data)
engine.SetMounted(addonName, mounted)
engine.ActiveGamemode()
engine.CloseServer()
engine.LightStyle(index, style)
engine.VideoSettings(settings)
```

--------------------------------

### Mesh Module

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517627

Functions for creating and manipulating meshes.

```APIDOC
## Mesh Module

### Description
Functions for creating and manipulating meshes.

### Endpoints
- `mesh.AdvanceVertex()`
- `mesh.Begin(primitiveType)`
- `mesh.Color(r, g, b, a)`
- `mesh.End()`
- `mesh.Normal(x, y, z)`
- `mesh.Position(x, y, z)`
- `mesh.Quad(x1, y1, z1, x2, y2, z2, x3, y3, z3, x4, y4, z4)`
- `mesh.QuadEasy(x, y, z, width, height, angle)`
- `mesh.Specular(r, g, b)`
- `mesh.TangentS(x, y, z)`
- `mesh.TangentT(x, y, z)`
- `mesh.TexCoord(u, v)`
- `mesh.UserData(data)`
- `mesh.VertexCount()`
```

--------------------------------

### GMod Entity: GetAnimTime

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A552474

Gets the current playback time of the entity's animation. Returns a float.

```Lua
Entity:GetAnimTime()
```

--------------------------------

### Task Methods

Source: https://wiki.facepunch.com/gmod/PhysObj%3AComputeShadowControl~history

Methods for initializing and running tasks.

```APIDOC
## Task Methods

### Description
Functions related to the initialization and execution of tasks.

### Methods
* **Init**() - Initializes the task.
* **InitEngine**() - Initializes the task using engine data.
* **InitFunctionName**(funcName) - Initializes the task with a function name.
* **IsEngineType**() - Checks if the task is of engine type.
* **IsFNameType**() - Checks if the task is of FName type.
* **Run**() - Runs the task.
* **Run_FName**() - Runs the task using FName.
* **Start**() - Starts the task.
* **Start_FName**() - Starts the task using FName.
```

--------------------------------

### Initialization and Management Functions

Source: https://wiki.facepunch.com/gmod/Player%3AIsWorldClicking~history

Functions for starting processes and managing game states.

```APIDOC
## Initialization and Management Functions

### Description
Functions to initiate operations and manage the lifecycle of game elements.

### Functions
- **Start**
```

--------------------------------

### GMod Entity: GetAnimCount

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A552474

Gets the number of animations available for the entity's model. Returns an integer.

```Lua
Entity:GetAnimCount()
```

--------------------------------

### Garry's Mod Addon Preset Management

Source: https://wiki.facepunch.com/gmod/GM%3AStartCommand~edit

Functions for creating, deleting, loading, and saving addon presets in Garry's Mod.

```Lua
CreateNewAddonPreset( name )
DeleteAddonPreset( name )
ListAddonPresets()
LoadAddonPresets( filename )
SaveAddonPresets( filename )
```

--------------------------------

### GMod Entity: EyePos

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A552474

Gets the current eye position of the entity. Useful for AI or player-controlled entities.

```Lua
Entity:EyePos()
```

--------------------------------

### Start API

Source: https://wiki.facepunch.com/gmod/PANEL%3AOnDocumentReady~history

Initiates a process or action.

```APIDOC
## Start API Endpoints

### Start Process
Starts a process.

* **Method:** POST
* **Endpoint:** `/start`
```

--------------------------------

### GMod Entity: EyeAngles

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A552474

Gets the current eye angles of the entity. Useful for AI or player-controlled entities.

```Lua
Entity:EyeAngles()
```

--------------------------------

### Control Size to Contents with DSizeToContents

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A526509

Functions for setting and getting the X and Y dimensions of an element based on its content.

```Lua
DSizeToContents:GetSizeX()
DSizeToContents:GetSizeY()
DSizeToContents:SetSizeX(size)
DSizeToContents:SetSizeY(size)
```

--------------------------------

### Get Decimals for Float Property with DProperty_Float

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A526509

Retrieves the number of decimal places for a float property input.

```Lua
DProperty_Float:GetDecimals()
```

--------------------------------

### Writing a Basic 'Hello World' Lua Script

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A517283

This snippet demonstrates how to write a simple 'Hello World' message to the Garry's Mod console using the `print` function. It's the first step in Lua scripting for the game.

```lua
print( "Hello world" )
```

--------------------------------

### NPC Engine Task Management

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A519166

Functions for starting and running engine tasks for NPCs, likely related to AI processing or behavior execution.

```Lua
StartEngineTask( npc, taskName )
RunEngineTask( npc, taskName )
```

--------------------------------

### Control Progress Bars with DProgress

Source: https://wiki.facepunch.com/gmod/Beginner_Tutorial_Intro~diff%3A526509

Functions for setting and getting the progress fraction of a progress bar element.

```Lua
DProgress:GetFraction()
DProgress:SetFraction(fraction)
```