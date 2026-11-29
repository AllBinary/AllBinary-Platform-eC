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
// package org.allbinary.game.input.form
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "RTSFormInput"
import "WaypointRTSFormInput"
import "UnitRTSFormInput"
import "Group"
import "GeographicMapCompositeInterface"
import "BasicGeographicMap"
import "AllBinaryGameLayerManager"
import "ScrollSelectionForm"
import "CollidableDestroyableDamageableLayer"
import "RTSPlayerLayerInterface"
import "AllBinaryLayerManager"
import "GPoint"
import "CommonStrings"
import "CommonLabels"
import "ABCustomItem"

public class CompositeRTSFormInput : RTSFormInput
{
public:
   RTSFormInput * rtsFormInputArray;
   int * itemIndex;
   bool isPrimaryWaypointCreator;
   CompositeRTSFormInput jinit_CompositeRTSFormInput_3(Group * groupInterface, bool isPrimaryWaypointCreator, int * itemIndex)
   {
      {
        jinit_RTSFormInput_1(groupInterface);
        this.itemIndex = itemIndex;
        this.isPrimaryWaypointCreator = isPrimaryWaypointCreator;
        this.rtsFormInputArray = ((RTSFormInput *) JR_newArray(sizeof(RTSFormInput), 2));
        this.rtsFormInputArray[0] = (WaypointRTSFormInput { }).jinit_WaypointRTSFormInput_2(this.groupInterfaceArray, isPrimaryWaypointCreator);
        this.rtsFormInputArray[1] = (UnitRTSFormInput { }).jinit_UnitRTSFormInput_1(this.groupInterfaceArray);
      }
      return this;
   }
   virtual void setAllBinaryGameLayerManager(AllBinaryGameLayerManager allBinaryGameLayerManager)
   {
        JObject geographicMapCompositeInterface;
        BasicGeographicMap geographicMapInterface;
        int size;
        RTSFormInput::setAllBinaryGameLayerManager(allBinaryGameLayerManager);
        geographicMapCompositeInterface = ((JObject)(allBinaryGameLayerManager));
        geographicMapInterface = ((BasicGeographicMap *)((void * (*)(void *))JR_method(geographicMapCompositeInterface, "getGeographicMapInterface"))(geographicMapCompositeInterface))[0];
        size = JR_len(this.rtsFormInputArray);
        { int index; for (index = 0; index < size; index++) {
            this.rtsFormInputArray[index].setAllBinaryGameLayerManager(allBinaryGameLayerManager);
        } }
   }
   virtual void processAtPoint(CollidableDestroyableDamageableLayer associatedRtsLayer, JObject rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, GPoint point)
   {
        ScrollSelectionForm scrollSelectionForm;
        int index;
        scrollSelectionForm = ((ScrollSelectionForm)((void * (*)(void *))JR_method(rtsPlayerLayerInterface, "getCurrentScrollSelectionForm"))(rtsPlayerLayerInterface));
        index = scrollSelectionForm.getSelectedIndexForPoint(point);
        if (this.isStickyItemSelected() && associatedRtsLayer == CollidableDestroyableDamageableLayer_getNullInstance()) {
            if (this.getSelectedStickyItemIndex() <= this.itemIndex[0]) {
                this.rtsFormInputArray[0].processAtPoint(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point);
            }
        } else if (index > this.itemIndex[0]) {
            this.rtsFormInputArray[1].processAtPoint(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point);
        }
   }
   virtual void processGameSpecific(CollidableDestroyableDamageableLayer associatedRtsLayer, JObject rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, ABCustomItem item, int index)
   {
      CommonLabels jtemp1;
        CommonStrings commonStrings;
        commonStrings = CommonStrings_getInstance();
        jtemp1 = CommonLabels_getInstance();
        this.logUtil.putF(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(jtemp1.INDEX_LABEL), JR_ofInt(index))), JR_ofString(JR_lit(" > ")))), JR_ofInt(this.itemIndex[0])), this, commonStrings.PROCESS);
        if (this.isStickyItemSelected() && associatedRtsLayer == CollidableDestroyableDamageableLayer_getNullInstance()) {
            if (this.getSelectedStickyItemIndex() <= this.itemIndex[0]) {
                this.rtsFormInputArray[0].processGameSpecific(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index);
            }
        } else if (index > this.itemIndex[0]) {
            this.rtsFormInputArray[1].processGameSpecific(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index);
        }
   }
   virtual bool processSticky(CollidableDestroyableDamageableLayer associatedRtsLayer, JObject rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, GPoint point)
   {
        return this.rtsFormInputArray[0].processSticky(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point);
   }
   virtual void processStickyGameSpecific(CollidableDestroyableDamageableLayer associatedRtsLayer, JObject rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, ABCustomItem item, int index)
   {
        this.rtsFormInputArray[0].processStickyGameSpecific(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index);
   }
   virtual int getSelectedStickyItemIndex()
   {
        return this.rtsFormInputArray[0].getSelectedStickyItemIndex();
   }
   virtual bool isStickyItemSelected()
   {
        return this.rtsFormInputArray[0].isStickyItemSelected();
   }
   virtual void setStickyItemSelected(bool stickyItemSelected)
   {
        this.rtsFormInputArray[0].setStickyItemSelected(stickyItemSelected);
   }
   virtual ABCustomItem getSelectedStickyItem()
   {
        return this.rtsFormInputArray[0].getSelectedStickyItem();
   }
   virtual void setSelectedStickyItem(ABCustomItem selectedStickyItem)
   {
        this.rtsFormInputArray[0].setSelectedStickyItem(selectedStickyItem);
   }
};


void CompositeRTSFormInput_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


