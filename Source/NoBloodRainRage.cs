using System.Collections.Generic;
using System.Linq;
using System.Reflection;
using HarmonyLib;
using RimWorld;
using Verse;

namespace Lilly.NoBloodRainRage
{
    [StaticConstructorOnStartup]
    public static class NoBloodRainRage
    {
        static NoBloodRainRage()
        {
            new Harmony("Lilly.NoBloodRainRage").PatchAll();
        }
    }

    [HarmonyPatch]
    internal static class Patch_HediffSet_AddHediff
    {
        // Target the AddHediff overload that creates a hediff from a HediffDef.
        // Selecting by signature avoids hard-coding optional parameters that may
        // differ between RimWorld point releases.
        private static IEnumerable<MethodBase> TargetMethods()
        {
            return typeof(HediffSet)
                .GetMethods(BindingFlags.Instance | BindingFlags.Public | BindingFlags.NonPublic)
                .Where(m => m.Name == "AddHediff"
                    && m.ReturnType == typeof(Hediff)
                    && m.GetParameters().Length > 0
                    && m.GetParameters()[0].ParameterType == typeof(HediffDef));
        }

        private static bool Prefix(object[] __args, ref Hediff __result)
        {
            if (__args == null || __args.Length == 0)
                return true;

            HediffDef def = __args[0] as HediffDef;
            if (def == null || def.defName != "BloodRage")
                return true;

            // Cancel the addition of BloodRage. No other hediff is affected.
            __result = null;
            return false;
        }
    }
}
