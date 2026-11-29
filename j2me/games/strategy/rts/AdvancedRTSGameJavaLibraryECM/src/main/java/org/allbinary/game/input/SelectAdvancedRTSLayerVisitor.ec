/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot 
 *   
 */
// Generated Code Do Not Modify
// package org.allbinary.game.input
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Visitor"
import "SelectedRTSLayersPlayerGameInput"
import "CollidableDestroyableDamageableLayer"
import "BuildingLayer"
import "AdvancedRTSGameLayer"
import "AssignWaypointsUtil"
import "BasicArrayList"
import "RTSLayer"
import "UnitLayer"
import "NullUtil"

public class SelectAdvancedRTSLayerVisitor : Visitor
{
public:
   SelectedRTSLayersPlayerGameInput selectedRTSLayersPlayerGameInput;
   SelectAdvancedRTSLayerVisitor jinit_SelectAdvancedRTSLayerVisitor_1(SelectedRTSLayersPlayerGameInput selectedRTSLayersPlayerGameInput)
   {
      jinit_Visitor_0();
      {
        this.selectedRTSLayersPlayerGameInput = selectedRTSLayersPlayerGameInput;
      }
      return this;
   }
   virtual JObject visit(JObject anyType)
   {
      NullUtil jtemp1;
        CollidableDestroyableDamageableLayer selectedLayer;
        selectedLayer = ((CollidableDestroyableDamageableLayer)(anyType));
        if (selectedLayer != CollidableDestroyableDamageableLayer_getNullInstance() && selectedLayer.getType() == BuildingLayer_getStaticType()) {
            AdvancedRTSGameLayer rtsGameLayer;
            AssignWaypointsUtil assignWaypointsUtil;
            BasicArrayList list;
            RTSLayer currentRTSLayer;
            UnitLayer unitLayer;
            rtsGameLayer = ((AdvancedRTSGameLayer)(selectedLayer));
            assignWaypointsUtil = AssignWaypointsUtil_getInstance();
            list = this.selectedRTSLayersPlayerGameInput.getSelectedBasicArrayList();
            currentRTSLayer = null;
            unitLayer = null;
            { int index; for (index = list.size() - 1; index >= 0; index--) {
                currentRTSLayer = ((RTSLayer)(list.get_(index)));
                if (currentRTSLayer.getType() == UnitLayer_getStaticType()) {
                    unitLayer = ((UnitLayer)(currentRTSLayer));
                    unitLayer.setParentLayer(rtsGameLayer);
                    assignWaypointsUtil.set_(unitLayer, rtsGameLayer);
                }
            } }
        }
        jtemp1 = NullUtil_getInstance();
        return jtemp1.NULL_OBJECT;
   }
};


void SelectAdvancedRTSLayerVisitor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


