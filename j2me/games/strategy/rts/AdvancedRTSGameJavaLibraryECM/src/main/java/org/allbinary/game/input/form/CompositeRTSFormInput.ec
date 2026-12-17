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
        jinit_RTSFormInput_1((void *)(groupInterface));
        this.itemIndex = itemIndex;
        this.isPrimaryWaypointCreator = isPrimaryWaypointCreator;
        this.rtsFormInputArray = ((RTSFormInput *) JR_newArray(sizeof(RTSFormInput), 2));
        this.rtsFormInputArray[JR_index((void *)(this.rtsFormInputArray), 0)] = (WaypointRTSFormInput { }).jinit_WaypointRTSFormInput_2((void *)(this.groupInterfaceArray), isPrimaryWaypointCreator);
        this.rtsFormInputArray[JR_index((void *)(this.rtsFormInputArray), 1)] = (UnitRTSFormInput { }).jinit_UnitRTSFormInput_1((void *)(this.groupInterfaceArray));
      }
      return this;
   }
   virtual void setAllBinaryGameLayerManager(AllBinaryGameLayerManager allBinaryGameLayerManager)
   {
      RTSFormInput jtemp1;
        JObject geographicMapCompositeInterface;
        BasicGeographicMap geographicMapInterface;
        int size;
        RTSFormInput::setAllBinaryGameLayerManager(allBinaryGameLayerManager);
        geographicMapCompositeInterface = ((JObject)(allBinaryGameLayerManager));
        geographicMapInterface = ((BasicGeographicMap *)((void * (*)(void *))JR_method(geographicMapCompositeInterface, "getGeographicMapInterface"))(geographicMapCompositeInterface))[0];
        size = JR_len(this.rtsFormInputArray);
        { int index; for (index = 0; index < size; index++) {
            jtemp1 = this.rtsFormInputArray[JR_index((void *)(this.rtsFormInputArray), index)];
            jtemp1.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
        } }
   }
   virtual void processAtPoint(CollidableDestroyableDamageableLayer associatedRtsLayer, JObject rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, GPoint point)
   {
      RTSFormInput jtemp2;
      RTSFormInput jtemp3;
        ScrollSelectionForm scrollSelectionForm;
        int index;
        scrollSelectionForm = ((ScrollSelectionForm)((void * (*)(void *))JR_method(rtsPlayerLayerInterface, "getCurrentScrollSelectionForm"))(rtsPlayerLayerInterface));
        index = scrollSelectionForm.getSelectedIndexForPoint(point);
        if (this.isStickyItemSelected() && associatedRtsLayer == CollidableDestroyableDamageableLayer_getNullInstance()) {
            if (this.getSelectedStickyItemIndex() <= this.itemIndex[JR_index((void *)(this.itemIndex), 0)]) {
                jtemp3 = this.rtsFormInputArray[JR_index((void *)(this.rtsFormInputArray), 0)];
                jtemp3.processAtPoint(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point);
            }
        } else if (index > this.itemIndex[JR_index((void *)(this.itemIndex), 0)]) {
            jtemp2 = this.rtsFormInputArray[JR_index((void *)(this.rtsFormInputArray), 1)];
            jtemp2.processAtPoint(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point);
        }
   }
   virtual void processGameSpecific(CollidableDestroyableDamageableLayer associatedRtsLayer, JObject rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, ABCustomItem item, int index)
   {
      CommonLabels jtemp4;
      RTSFormInput jtemp5;
      RTSFormInput jtemp6;
        CommonStrings commonStrings;
        commonStrings = CommonStrings_getInstance();
        jtemp4 = CommonLabels_getInstance();
        this.logUtil.putF(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(jtemp4.INDEX_LABEL), JR_ofInt(index))), JR_ofString(JR_lit(" > ")))), JR_ofInt(this.itemIndex[JR_index((void *)(this.itemIndex), 0)])), this, commonStrings.PROCESS);
        if (this.isStickyItemSelected() && associatedRtsLayer == CollidableDestroyableDamageableLayer_getNullInstance()) {
            if (this.getSelectedStickyItemIndex() <= this.itemIndex[JR_index((void *)(this.itemIndex), 0)]) {
                jtemp6 = this.rtsFormInputArray[JR_index((void *)(this.rtsFormInputArray), 0)];
                jtemp6.processGameSpecific(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index);
            }
        } else if (index > this.itemIndex[JR_index((void *)(this.itemIndex), 0)]) {
            jtemp5 = this.rtsFormInputArray[JR_index((void *)(this.rtsFormInputArray), 1)];
            jtemp5.processGameSpecific(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index);
        }
   }
   virtual bool processSticky(CollidableDestroyableDamageableLayer associatedRtsLayer, JObject rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, GPoint point)
   {
      RTSFormInput jtemp7;
        jtemp7 = this.rtsFormInputArray[JR_index((void *)(this.rtsFormInputArray), 0)];
        return jtemp7.processSticky(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point);
   }
   virtual void processStickyGameSpecific(CollidableDestroyableDamageableLayer associatedRtsLayer, JObject rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, ABCustomItem item, int index)
   {
      RTSFormInput jtemp8;
        jtemp8 = this.rtsFormInputArray[JR_index((void *)(this.rtsFormInputArray), 0)];
        jtemp8.processStickyGameSpecific(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index);
   }
   virtual int getSelectedStickyItemIndex()
   {
      RTSFormInput jtemp9;
        jtemp9 = this.rtsFormInputArray[JR_index((void *)(this.rtsFormInputArray), 0)];
        return jtemp9.getSelectedStickyItemIndex();
   }
   virtual bool isStickyItemSelected()
   {
      RTSFormInput jtemp10;
        jtemp10 = this.rtsFormInputArray[JR_index((void *)(this.rtsFormInputArray), 0)];
        return jtemp10.isStickyItemSelected();
   }
   virtual void setStickyItemSelected(bool stickyItemSelected)
   {
      RTSFormInput jtemp11;
        jtemp11 = this.rtsFormInputArray[JR_index((void *)(this.rtsFormInputArray), 0)];
        jtemp11.setStickyItemSelected(stickyItemSelected);
   }
   virtual ABCustomItem getSelectedStickyItem()
   {
      RTSFormInput jtemp12;
        jtemp12 = this.rtsFormInputArray[JR_index((void *)(this.rtsFormInputArray), 0)];
        return jtemp12.getSelectedStickyItem();
   }
   virtual void setSelectedStickyItem(ABCustomItem selectedStickyItem)
   {
      RTSFormInput jtemp13;
        jtemp13 = this.rtsFormInputArray[JR_index((void *)(this.rtsFormInputArray), 0)];
        jtemp13.setSelectedStickyItem(selectedStickyItem);
   }
};


void CompositeRTSFormInput_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


