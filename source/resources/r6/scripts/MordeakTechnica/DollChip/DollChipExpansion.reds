module MordeakTechnica

@if(ModuleExists("CyberwareEx"))
import CyberwareEx.*

@if(ModuleExists("CyberwareEx"))
public class MordeakDollChipSlotTweak extends ScriptableTweak {
  protected func OnApply() -> Void {
    if IsOverrideMode() {
      return;
    }

    let equipmentAreaID: TweakDBID = t"EquipmentArea.SystemReplacementCW";
    let equipmentAreaSlots: array<TweakDBID> = TweakDBInterface.GetForeignKeyArray(equipmentAreaID + t".equipSlots");

    // Avoid adding a duplicate Optimization OS slot if another config already added it.
    let i: Int32 = 0;
    while i < ArraySize(equipmentAreaSlots) {
      let existingID: TweakDBID = TDBID.Create(s"EquipmentArea.SystemReplacementCW_Slot_\(i)_Perk_Intelligence_Central_Milestone_1_1");
      if equipmentAreaSlots[i] == existingID {
        return;
      }
      i += 1;
    }

    // Intelligence_Central_Milestone_1 is Optimization; append so existing Cyberware-EX slot order stays intact.
    let extraSlotIndex: Int32 = ArraySize(equipmentAreaSlots);
    ArrayPush(
      equipmentAreaSlots,
      CyberwareHelper.CreateEquipSlotRecord(
        gamedataEquipmentArea.SystemReplacementCW,
        extraSlotIndex,
        gamedataNewPerkType.Intelligence_Central_Milestone_1,
        1
      )
    );

    TweakDBManager.SetFlat(equipmentAreaID + t".equipSlots", equipmentAreaSlots);
    TweakDBManager.UpdateRecord(equipmentAreaID);
  }
}
