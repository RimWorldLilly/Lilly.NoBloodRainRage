# Lilly - No Blood Rain Rage

RimWorld 1.7 mod source. Requires Harmony and the Anomaly DLC.

## Behavior
- Prevents the `BloodRage` hediff from being added.
- Does not disable Blood Rain weather or its other effects.
- Does not remove a `BloodRage` hediff that was already present before this mod was enabled.

## Build
Open `Source/Lilly.NoBloodRainRage.csproj` and build with .NET Framework 4.7.2 targeting references available in your RimWorld installation.
If Harmony is installed in a different folder, update the `0Harmony` reference path in the project file.

## Note
This is source packaged for building, not a precompiled/verified DLL. Compile and test it in a copy of the game before using it in a main save.
